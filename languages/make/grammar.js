// inherits: _last_line
// The one of tree-sitter-make, with what it doesn't read of the manual of GNU make, and the conditionals of automake and
// the directives of BSD make.

const OPERATORS = ["=", ":=", "::=", ":::=", "?=", "+="];
const AUTOMATIC = ["@", "%", "<", "?", "^", "+", "/", "*"];

const FUNCTIONS = [
  "abspath", "addprefix", "addsuffix", "and", "basename", "call", "dir", "error", "eval", "file", "filter",
  "filter-out", "findstring", "firstword", "flavor", "foreach", "guile", "if", "info", "intcmp", "join", "lastword",
  "let", "notdir", "or", "origin", "patsubst", "realpath", "sort", "strip", "subst", "suffix", "value", "warning",
  "wildcard", "word", "wordlist", "words",
];

const KEYWORDS = [
  "define", "export", "if", "include", "load", "override", "private", "sinclude", "undefine", "unexport", "vpath",
];

// What a condition of BSD make asks
const CONDITIONS = ["commands", "defined", "empty", "exists", "make", "target"];
const CONDITION_SIGNS = ["&&", "||", "==", "!=", "<", "<=", ">", ">="];

const NL = token.immediate(/[\r\n]+/);
const WS = token.immediate(/[\t ]+/);

// Text up to one of some characters, a `$` or the end of the line, which a `\` takes to the next one.
const raw = (stops, ...others) => token(repeat1(choice(new RegExp(`[^${stops}$\\\\\\r\\n]`), /\\\r?\n/, ...others)));

// Text with what `$` puts in it.
const text = ($, stops, ...others) => repeat1(choice(raw(stops, "\\"), $._variable, $._function, $.escape, ...others));

const between = (open, rule, close) => seq(token.immediate(open), rule, close);
const delimited = rule => choice(between("(", rule, ")"), between("{", rule, "}"));

const modifiers = $ => repeat(alias($._next_modifier, $.modifier));

// A `$` before a `\` and its line end is a variable with no name, which puts two lines together
const reference = ($, sign) =>
  seq(sign, choice(delimited(seq($._variable_name, optional(seq($.modifier, modifiers($))))), alias(token.immediate(/[^({$\s\\]|\\(\r?\n)?/), $.word)));

const substitution = ($, sign) =>
  seq(
    sign,
    delimited(
      seq(
        field("text", choice($._variable_name, alias(choice(...AUTOMATIC.map(c => token(prec(1, c)))), $.word))),
        choice(seq(":", optional(field("pattern", $._primary)), "="), ":="),
        optional(field("replacement", $._primary)),
        modifiers($),
      ),
    ),
  );

const automatic = sign =>
  seq(
    sign,
    choice(
      ...AUTOMATIC.map(c => token.immediate(prec(1, c))),
      delimited(
        seq(
          choice(...AUTOMATIC.map(c => token(prec(1, c)))),
          optional(choice(token.immediate("D"), token.immediate("F"))),
        ),
      ),
    ),
  );

const functionName = names =>
  seq(field("function", choice(...names.map(name => token.immediate(name)))), choice(WS, NL));

const call = ($, sign) =>
  seq(
    sign,
    choice(
      between("(", seq(functionName(FUNCTIONS), optional($.arguments)), ")"),
      between("{", seq(functionName(FUNCTIONS), optional(alias($._brace_arguments, $.arguments))), "}"),
    ),
  );

const shell = ($, sign) =>
  seq(
    sign,
    choice(
      between("(", seq(functionName(["shell"]), alias($._paren_text, $.shell_command)), ")"),
      between("{", seq(functionName(["shell"]), alias($._brace_text, $.shell_command)), "}"),
    ),
  );

// A side of `S/a/b/`, with no variables in it
const changed = sign => `([^$${sign}\\\\\\r\\n]|\\\\.|\\$[^({${sign}\\r\\n])*\\$?`;

// `.if`, which can have blanks after the dot
const directive = (...names) => token(prec(1, seq(".", /[ \t]*/, choice(...names))));

const make = grammar(upstream, {
  name: "make",

  externals: $ => [
    $._recipe_tab,
    $._first_tab,
    $._loose_tab,
    $._first_bare,
    $._next_bare,
    $._condition_end,
    $._define_end,
  ],

  word: $ => $._plain_word,

  conflicts: $ => [[$.recipe], [$.recipe, $._ordinary_rule], [$.recipe, $._static_pattern_rule], [$._first_recipe], [$._loose_recipe]],

  rules: {
    // What a `define` has can be the lines of a recipe, with their tabs or with none
    makefile: $ => seq(optional(choice(alias($._first_recipe, $.recipe), alias($._bare_recipe, $.recipe))), repeat($._thing)),

    // A line can be only what `$(call …)` and others put in it, and a recipe can go on after a conditional that has
    // its rule
    _thing: $ =>
      choice($.rule, $._variable_definition, $._directive, seq($.list, NL), alias($._loose_recipe, $.recipe), $._bsd),

    _prefixed_recipe_line: $ => seq(alias($._recipe_tab, "\t"), optional($.recipe_line), NL),
    _first_recipe: $ => seq(alias($._first_tab, "\t"), optional($.recipe_line), NL, repeat($._recipe_part)),
    _bare_recipe: $ => seq($._first_bare, $.recipe_line, NL, repeat(seq($._next_bare, $.recipe_line, NL))),
    _loose_recipe: $ => seq(alias($._loose_tab, "\t"), optional($.recipe_line), NL, repeat($._recipe_part)),

    _ordinary_rule: $ =>
      seq(
        choice(
          seq($._targets, choice(":", "&:", "::", "&::", "!")),
          seq(alias($._keyword_target, $.targets), choice(":", "::")),
        ),
        optional(WS),
        optional($._prerequisites),
        choice($.recipe, NL),
      ),

    _static_pattern_rule: $ =>
      seq(
        $._targets,
        ":",
        optional(WS),
        $._target_pattern,
        ":",
        optional(WS),
        optional($._prerequisites_pattern),
        choice($.recipe, NL),
      ),

    _keyword_target: $ => alias(choice(...KEYWORDS), $.word),

    // The lines below a rule are its own before they are of the directive of BSD make around it
    recipe: $ =>
      prec.dynamic(1, choice(seq($._attached_recipe_line, NL, repeat($._recipe_part)), seq(NL, repeat1($._recipe_part)))),

    // A conditional is of the recipe when it only has lines of it
    _recipe_part: $ => choice($._prefixed_recipe_line, prec.dynamic(1, alias($._recipe_conditional, $.conditional))),

    _recipe_conditional: $ =>
      seq(
        field("condition", $._conditional_directives),
        repeat($._recipe_part),
        repeat(alias($._recipe_elsif, $.elsif_directive)),
        optional(alias($._recipe_else, $.else_directive)),
        $._endif,
      ),

    _recipe_elsif: $ => seq("else", field("condition", $._conditional_directives), repeat($._recipe_part)),

    _recipe_else: $ => seq("else", optional($._automake_condition), NL, repeat($._recipe_part)),

    recipe_line: $ =>
      choice(
        seq(repeat1(choice(...["@", "-", "+"].map(c => token(prec(1, c))))), optional(alias($._line_text, $.shell_text))),
        alias($._line_text, $.shell_text),
      ),

    variable_assignment: $ =>
      seq(
        optional($._target_or_pattern_assignment),
        $._name,
        optional(WS),
        field("operator", choice(...OPERATORS)),
        optional(WS),
        optional(field("value", alias($._assignment_text, $.text))),
        NL,
      ),

    // `a: private B = c`
    _target_or_pattern_assignment: ($, original) =>
      seq(original, repeat(seq(choice("export", "override", "private"), optional(WS)))),

    VPATH_assignment: $ =>
      seq(
        field("name", "VPATH"),
        optional(WS),
        field("operator", choice(...OPERATORS)),
        optional(WS),
        optional(field("value", $.paths)),
        NL,
      ),

    shell_assignment: $ =>
      seq(
        $._name,
        optional(WS),
        field("operator", "!="),
        optional(WS),
        optional(field("value", alias($._line_text, $.shell_command))),
        NL,
      ),

    // `obj-$(CONFIG_A) += a.o`
    _name: $ => field("name", $._primary),

    define_directive: $ =>
      seq(
        "define",
        $._name,
        optional(WS),
        optional(field("operator", choice(...OPERATORS))),
        optional(WS),
        NL,
        optional(field("value", $.raw_text)),
        choice(seq(token(prec(1, "endef")), NL), alias($._define_end, "endef")),
      ),

    raw_text: $ => repeat1(choice($._rawline, $._rawdefine)),

    _rawline: $ => choice(NL, seq(repeat1(choice($._raw, $.escape)), NL)),
    _raw: _ => token(choice(/[^$\r\n]+/, "$")),

    // One that is in another
    _rawdefine: $ =>
      seq(
        $._raw_define,
        NL,
        repeat(choice($._rawline, $._rawdefine)),
        choice(seq($._raw_endef, NL), $._define_end),
      ),
    _raw_define: _ => token(prec(1, /define[ \t][^\r\n]*/)),
    _raw_endef: _ => token(prec(1, "endef")),

    _directive: ($, original) => choice(original, $.load_directive),

    load_directive: $ => seq(choice("load", "-load"), field("filenames", $.list), NL),

    export_directive: ($, original) => choice(original, seq("export", $.define_directive)),

    // Conditionals

    conditional: $ =>
      seq(
        field("condition", $._conditional_directives),
        optional(field("consequence", $._conditional_consequence)),
        repeat($.elsif_directive),
        optional($.else_directive),
        $._endif,
      ),

    _endif: $ => seq("endif", optional($._automake_condition), NL),

    else_directive: $ =>
      seq("else", optional($._automake_condition), NL, optional(field("consequence", $._conditional_consequence))),

    _conditional_consequence: $ => repeat1($._thing),

    _conditional_directives: ($, original) => choice(original, $.if_directive),

    // `if A` of automake, whose `else` and `endif` can say it again
    if_directive: $ => seq("if", $._automake_condition, NL),

    _automake_condition: $ => seq(optional("!"), field("variable", $.word)),

    _conditional_args_cmp: $ =>
      choice(
        seq(
          "(",
          optional(field("arg0", alias($._argument, $.text))),
          ",",
          optional(field("arg1", alias($._argument, $.text))),
          ")",
        ),
        seq(field("arg0", $._primary), field("arg1", $._primary)),
      ),

    // Variables and functions. A `$$` is a `$` in a text, and in the name of a file it is for the second expansion

    variable_reference: $ => reference($, "$"),
    substitution_reference: $ => substitution($, "$"),
    automatic_variable: _ => automatic("$"),
    function_call: $ => call($, "$"),
    shell_function: $ => shell($, "$"),

    _second_expansion: $ =>
      choice(
        alias($._second_reference, $.variable_reference),
        alias($._second_substitution, $.substitution_reference),
        alias($._second_automatic, $.automatic_variable),
        alias($._second_call, $.function_call),
        alias($._second_shell, $.shell_function),
      ),

    _second_reference: $ => reference($, "$$"),
    _second_substitution: $ => substitution($, "$$"),
    _second_automatic: _ => automatic("$$"),
    _second_call: $ => call($, "$$"),
    _second_shell: $ => shell($, "$$"),

    _primary: ($, original) => choice(original, $._second_expansion),

    // One can have the name of a function: `$(dir)`
    _variable_name: $ =>
      choice($._primary, seq("!", $._primary), $._bsd_test, alias(choice(...[...FUNCTIONS, "shell"].map(name => token.immediate(name))), $.word)),

    // `${A:M*.c:S/a/b/}` of BSD make. The first one with a `=` is the `:a=b` of all
    modifier: $ =>
      seq(":", choice($._modifier_change, $._modifier_loop, "[#]", seq(optional($._primary), repeat(seq($._modifier_text, optional($._primary)))))),
    _next_modifier: $ =>
      seq(":", choice($._modifier_change, $._modifier_loop, "[#]", seq(optional($._primary), repeat(seq(choice($._modifier_text, "="), optional($._primary)))))),
    _modifier_text: _ => token(prec(-1, /[^=:${}\r\n]+/)),

    // `S/a/b/g` and `C/a/b/`, with any sign for the `/`
    _modifier_change: _ =>
      token(
        prec(
          1,
          choice(
            ...["/", ",", "\\|", "@", "!", ":", "\\^", "%", "#", "~", "="].map(
              sign => new RegExp(`[SC]${sign}${changed(sign)}${sign}${changed(sign)}${sign}[1gW]*`),
            ),
          ),
        ),
      ),

    // `@v@a ${v}@`, with a text for each word
    _modifier_loop: $ =>
      seq(token(prec(1, /@[\w.]+@/)), repeat(choice($._variable, $._function, $.escape, token(prec(1, /([^@${}\\\r\n]|\\.)+/)))), token(prec(1, "@"))),

    // `${"${A}" == "b":?c:d}`
    _bsd_test: $ => seq($._primary, choice("==", "!="), $._primary),

    arguments: $ => choice($._field_argument, seq(optional($._field_argument), repeat1(seq(",", optional($._field_argument))))),
    _field_argument: $ => field("argument", alias($._argument, $.text)),
    _argument: $ => text($, "(),", $._paren_group),

    _brace_arguments: $ =>
      choice(
        $._field_brace_argument,
        seq(optional($._field_brace_argument), repeat1(seq(",", optional($._field_brace_argument)))),
      ),
    _field_brace_argument: $ => field("argument", alias($._brace_argument, $.text)),
    _brace_argument: $ => text($, "{},", $._brace_group),

    // Text

    _paren_text: $ => text($, "()", $._paren_group),
    _paren_group: $ => seq("(", optional($._paren_text), ")"),
    _brace_text: $ => text($, "{}", $._brace_group),
    _brace_group: $ => seq("{", optional($._brace_text), "}"),
    _line_text: $ => text($, ""),
    // A `#` starts a comment here, and `\#` is one that doesn't
    _assignment_text: $ =>
      repeat1(choice(raw("#", /\\[^#$\r\n]/), "\\", $._variable, $._function, $.escape, alias(token(prec(1, /\\#/)), $.escape))),
    escape: _ => "$$",

    string: $ =>
      field(
        "string",
        choice(
          seq('"', repeat(choice($._variable, $._function, $.escape, token(prec(-1, /([^"$\r\n\\]|\\.)+/)))), '"'),
          seq("'", repeat(choice($._variable, $._function, $.escape, token(prec(-1, /([^'$\r\n\\]|\\.)+/)))), "'"),
        ),
      ),

    // The `+` of `A+=b` and the `?` of `A?=b` aren't of the name
    word: $ => seq($._plain_word, optional(token.immediate(/[+?]+/))),
    _plain_word: _ =>
      token(repeat1(seq(/[+?]*/, choice(/[a-zA-Z0-9%\-.@_*/~\[\]<>]/, /![a-zA-Z0-9_]/, /\\[^\r\n]/)))),

    // BSD make. What comes below one of its directives can be of the recipe above it

    _bsd: $ =>
      prec.right(
        seq(
          choice($.bsd_conditional, $.bsd_for, $.bsd_directive),
          optional(alias(repeat1($._prefixed_recipe_line), $.recipe)),
        ),
      ),

    bsd_conditional: $ =>
      seq(
        alias(directive("if", "ifdef", "ifndef", "ifmake", "ifnmake"), ".if"),
        $._bsd_condition,
        repeat($._bsd_part),
        repeat($.bsd_elif),
        optional($.bsd_else),
        alias(directive("endif"), ".endif"),
        NL,
      ),

    bsd_elif: $ =>
      seq(
        alias(directive("elif", "elifdef", "elifndef", "elifmake", "elifnmake"), ".elif"),
        $._bsd_condition,
        repeat($._bsd_part),
      ),

    bsd_else: $ => seq(alias(directive("else"), ".else"), NL, repeat($._bsd_part)),

    _bsd_condition: $ => seq(field("condition", $.condition), $._condition_end),

    // `defined(A) && ${B:Mc} != "d"`
    condition: $ => $._condition,
    _condition: $ => seq($._asked, repeat(seq(choice(...CONDITION_SIGNS), $._asked))),
    _asked: $ => seq(repeat(alias(token(prec(1, "!")), "!")), choice($._primary, $.condition_call, seq("(", $._condition, ")"))),
    condition_call: $ =>
      seq(
        field("function", choice(...CONDITIONS)),
        "(",
        optional(field("argument", $._primary)),
        modifiers($),
        ")",
      ),

    bsd_for: $ =>
      seq(
        alias(directive("for"), ".for"),
        repeat1(field("variable", $.word)),
        "in",
        optional(field("value", alias($._assignment_text, $.text))),
        NL,
        repeat($._bsd_part),
        alias(directive("endfor"), ".endfor"),
        NL,
      ),

    bsd_directive: $ =>
      seq(
        field(
          "directive",
          choice(
            alias(directive("include", "-include", "sinclude", "dinclude"), ".include"),
            alias(directive("export", "export-env", "export-literal", "unexport", "unexport-env"), ".export"),
            alias(directive("error", "warning", "info"), ".error"),
            alias(directive("undef"), ".undef"),
          ),
        ),
        optional(field("value", alias($._assignment_text, $.text))),
        NL,
      ),

    _bsd_part: $ => choice($._thing, $._prefixed_recipe_line),
  },
});

module.exports = grammar(make, {
  name: "make",

  externals: ($, original) => [...original, $._file_end],

  rules: last_line(make),
});
