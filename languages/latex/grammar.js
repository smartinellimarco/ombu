const rules = upstream.grammar.rules;

// The commands that are a statement of their own, by their names. `_environment_definition` is one of the rules
// of `environment_definition`.
const names_in = (name) =>
  JSON.stringify(rules[name])
    .match(/"(\\\\)?[a-zA-Z_]+\*?"/g)
    .map((it) => JSON.parse(it))
    .flatMap((it) => (it.startsWith("\\") ? [it] : /^_.*(definition|copy)$/.test(it) ? names_in(it) : []));

// What defines a command takes any name, so the scanner says when there is none after it
const DEFINITIONS = ["new_command_definition", "old_command_definition", "let_command_definition"];

const commands = [
  ...new Set(
    rules._command.members
      .map((it) => it.name)
      .filter((it) => !DEFINITIONS.includes(it))
      .flatMap(names_in),
  ),
].filter((it) => it !== "\\and");

const VERBS = ["\\verb", "\\verb*", "\\Verb", "\\lstinline"];

const RAW = [
  "BVerbatim",
  "LVerbatim",
  "SaveVerbatim",
  "Verbatim",
  "Verbatim*",
  "codeexample",
  "tcblisting",
  "verbatim*",
];

const MATH = JSON.stringify(rules._math_environment_name)
  .match(/"value":"[a-z]+\*?"/g)
  .map((it) => it.slice(9, -1));

module.exports = grammar(upstream, {
  name: "latex",

  externals: ($, original) => [
    ...original,
    $._raw_text,
    $._delimited_text,
    $._lone_word,
    $._formula_open,
    $._formula_close,
    $._display_open,
    $._display_close,
    $._lone_dollar,
    $._paren_open,
    $._bracket_open,
  ],

  conflicts: ($, original) => [
    ...original,
    [$.generic_environment, $._loose_mark],
    [$.math_environment, $._loose_mark],
  ],

  rules: {
    _text_content: ($, original) =>
      choice(
        original,
        $.escaped_character,
        $._lone_sign,
      ),

    _text_with_env_content: ($, original) => choice(original, alias($._raw_environment, $.verbatim_environment)),

    _command: ($, original) => choice(original, $.inline_verbatim),

    // `\verb|{|`
    inline_verbatim: $ =>
      seq(
        field("command", choice(...VERBS)),
        optional($.brack_group_key_value),
        field("code", alias($._delimited_text, $.source_code)),
      ),

    _raw_environment: $ =>
      seq(
        field("begin", alias($._raw_begin, $.begin)),
        field("verbatim", alias($._raw_text, $.comment)),
        field("end", alias($._raw_end, $.end)),
      ),

    _raw_begin: $ =>
      choice(
        seq(
          field("command", "\\begin"),
          field("name", alias($._raw_group, $.curly_group_text)),
          optional(field("options", $.brack_group)),
        ),
        seq(
          field("command", "\\begin"),
          field("name", alias($._file_group, $.curly_group_text)),
          optional(field("options", $.brack_group)),
          $.curly_group_path,
        ),
      ),

    _raw_end: $ =>
      seq(
        field("command", "\\end"),
        field("name", choice(alias($._raw_group, $.curly_group_text), alias($._file_group, $.curly_group_text))),
      ),

    _raw_group: $ => seq("{", field("text", alias($._raw_name, $.text)), "}"),
    _raw_name: $ => field("word", alias(choice(...RAW), $.word)),

    _file_group: $ => seq("{", field("text", alias($._file_name, $.text)), "}"),
    _file_name: $ => field("word", alias(choice("filecontents", "filecontents*"), $.word)),

    begin: ($, original) => with_dashed_names($, original),
    end: ($, original) => with_dashed_names($, original),
    _dashed_group: $ => seq("{", field("text", alias($._dashed_name, $.text)), "}"),
    _dashed_name: $ =>
      seq(field("word", alias(choice(...MATH), $.word)), repeat1(field("word", choice($.operator, $.word)))),

    _listing_environment_begin: ($, original) =>
      seq(...original.members.slice(0, 2), optional(field("options", $.brack_group_key_value))),

    // ^^J
    escaped_character: _ => token(prec(1, choice(/\^\^(\^\^[0-9a-f]{4}|[0-9a-f]{2}|[^\s])/, /`\\[^a-zA-Z@\s]/))),

    // A `#`, a `_` or a `^` with nothing it is of, and a brace that is a character: \ifnum0=`{
    _lone_sign: $ =>
      choice(
        alias($._lone_dollar, $.operator),
        alias(/#+/, $.operator),
        alias(token(prec(1, /=[ \t]*`[{}]/)), $.operator),
      ),

    // A `$` or a `\[` with no end in its group and its paragraph opens nothing
    inline_formula: $ =>
      choice(formula($, $._formula_open, "$", alias($._formula_close, "$")), formula($, $._paren_open, "\\(", "\\)")),
    displayed_equation: $ =>
      choice(
        formula($, $._display_open, "$$", alias($._display_close, "$$")),
        formula($, $._bracket_open, "\\[", "\\]"),
      ),

    subscript: $ => script($, "_", "subscript"),
    superscript: $ => script($, "^", "superscript"),

    // A command with no arguments, as `\cite` in `\let\cite\x`
    generic_command: ($, original) =>
      choice(
        original,
        prec(-1, field("command", alias(choice(...commands, ...VERBS, $._lone_word), $.command_name))),
      ),

    // Also the names of LaTeX 3: \int_new:N, \l_my_tl, \fi:
    command_name: _ =>
      token(
        choice(
          /\\([^\r\n]|[@a-zA-Z]+\*?)?/,
          /\\[lgcqs]_[a-zA-Z@_]+/,
          /\\[a-zA-Z@]*_[a-zA-Z@_][a-zA-Z@_]+(:[NncVvoxefTFpwD]*)?/,
          /\\(else|fi|or|use|exp|cs):[NncVvoxefTFpwD]*/,
        ),
      ),

    // \def\be{\begin{equation}}
    curly_group: $ => seq("{", repeat(choice($._root_content, $._loose_mark)), "}"),

    _loose_mark: $ =>
      prec.dynamic(
        -1,
        choice(
          $.begin,
          $.end,
          alias($._math_environment_begin, $.begin),
          alias($._math_environment_end, $.end),
        ),
      ),

    _enum_itemdeclaration: $ =>
      prec.right(seq(field("command", choice("\\item", "\\item*")), field("label", optional($.brack_group)))),

    label: $ => repeat1(choice($._label_text, $.placeholder, alias($._label_command, $.generic_command))),
    _label_command: $ => prec.right(seq(field("command", $.command_name), repeat(field("arg", $.curly_group)))),
    _label_text: _ => rules.label,

    brack_group_key_value: $ => seq("[", ...pairs($), "]"),
    curly_group_key_value: $ => seq("{", ...pairs($), "}"),
    key_value_pair: $ => seq(field("key", choice($.text, $.curly_group)), optional(seq("=", optional(field("value", $.value))))),

    brack_group_argc: $ => seq("[", field("value", choice($.argc, $.placeholder)), "]"),

    old_command_definition: ($, original) =>
      seq(original.members[0], field("declaration", choice($.command_name, $.placeholder, $._active_character))),

    // Its body can be missing, as when the name is what a `\csname` makes
    _new_command_definition: ($, original) =>
      prec.right(
        seq(
          original.members[0],
          optional("<>"),
          original.members[1],
          optional(seq(field("argc", $.brack_group_argc), field("default", optional($.brack_group)))),
          optional(field("implementation", $.curly_group)),
        ),
      ),

    _environment_definition: ($, original) =>
      seq(
        original.members[0],
        field("name", $.curly_group_text),
        optional(seq(field("argc", $.brack_group_argc), field("default", optional($.brack_group)))),
        field("begin", $.curly_group_impl),
        field("end", $.curly_group_impl),
      ),

    let_command_definition: $ =>
      prec.right(
        seq(
          field("command", choice("\\let", "\\glet")),
          field("declaration", choice($.command_name, $.placeholder, $._active_character)),
          optional("="),
          optional(
            field(
              "implementation",
              choice($.command_name, $.placeholder, $._active_character, alias("\\iffalse", $.command_name)),
            ),
          ),
        ),
      ),

    // {page}, and {#1} in a macro
    curly_group_word: $ =>
      choice(prec(2, seq("{", field("word", $.word), "}")), seq("{", field("word", $.text), "}")),
    brack_group_word: $ =>
      choice(prec(2, seq("[", field("word", $.word), "]")), seq("[", field("word", $.text), "]")),
    curly_group_value: $ =>
      seq("{", choice(seq(field("value", $.value_literal), optional($.text)), field("value", $.text)), "}"),
    value_literal: _ => token(prec(1, /-?(\d+\.)?\d+/)),

    counter_definition: $ => counter($, "\\setcounter"),
    counter_addition: $ => counter($, "\\addtocounter"),

    curly_group_author_list: $ => {
      const author = alias(repeat1(choice($._text_content, ",", "=", "[", "]")), $.author);

      return seq("{", optional(seq(author, repeat(seq(alias("\\and", $.command_name), author)))), "}");
    },

    _math_delimiter_part: ($, original) => choice(original, $.placeholder),

    _active_character: $ => alias("~", $.command_name),
  },
});

function formula($, open, name, close) {
  return prec.left(seq(alias(open, name), repeat($._root_content), close));
}

// `math-operator` starts as `math` does
function with_dashed_names($, rule) {
  if (rule.content) return { ...rule, content: with_dashed_names($, rule.content) };
  if (rule.members) return { ...rule, members: rule.members.map((it) => with_dashed_names($, it)) };
  if (rule.name === "curly_group_text") return choice(rule, alias($._dashed_group, $.curly_group_text));

  return rule;
}

function script($, sign, name) {
  return prec.right(
    seq(sign, optional(field(name, choice($.curly_group, $.letter, $.command_name, $.placeholder)))),
  );
}

function counter($, name) {
  return seq(
    field("command", name),
    field("counter", $.curly_group_word),
    field("value", choice($.curly_group_value, $.command_name)),
  );
}

function pairs($) {
  const pair = field("pair", $.key_value_pair);

  return [optional(pair), repeat(seq(",", optional(pair)))];
}
