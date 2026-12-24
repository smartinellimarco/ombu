// https://lean-lang.org/doc/reference/latest/
// https://github.com/leanprover/lean4/tree/master/src/Lean/Parser
//
// Whoever writes Lean adds syntax to it, so a term is a row: names and what they take, any signs, and
// the few words that open something. A tactic or a command is a name and a row.

const LETTER =
  "a-zA-Z_\\u00c0-\\u00d6\\u00d8-\\u00f6\\u00f8-\\u017f\\u0391-\\u039f\\u03a1\\u03a2\\u03a4-\\u03ba\\u03bc-\\u03fb" +
  "\\u1f00-\\u1ffe\\u2100-\\u214f\\u{1d400}-\\u{1d7ff}";
const REST = `${LETTER}0-9'!?\\u2080-\\u2089\\u2090-\\u209c\\u1d62-\\u1d6a\\u2c7c`;
const PART = `([${LETTER}][${REST}]*|«[^»\\n]*»)`;
const NAME = `${PART}(\\.${PART})*`;

const SIGN = "\\p{Sm}\\p{So}\\p{Sk}\\p{Po}\\p{Pd}\\p{Lm}\\p{No}";

// What goes with a sign, as in `→ₗ`, `⁻¹'` and `×ˢ`
const MARKS = "[\\u2080-\\u209c\\u1d2c-\\u1d6a\\u02b0-\\u02ff\\u2070-\\u207f\\u00b2\\u00b3\\u00b9\\u2c7c\\u1d9c'ᗮ]";

// `$a`, and what goes after it if they are many
const SPLICED = `[${LETTER}][${LETTER}0-9'\\u2080-\\u2089]*([?!]'+)?(\\.[${LETTER}][${LETTER}0-9]*)*`;
const MANY = "[,;|]?[*?+]|,\\*,\\?";

const DECLARES = ["abbrev", "axiom", "def", "example", "instance", "lemma", "opaque", "theorem"];
const MODIFIERS = [
  "local",
  "meta",
  "noncomputable",
  "nonrec",
  "partial",
  "private",
  "protected",
  "public",
  "scoped",
  "unsafe",
];

const COMMANDS = ["attribute", "end", "export", "import", "namespace", "open", "section", "set_option"];

// The tactics that take others
const COMBINES = [
  "all_goals",
  "any_goals",
  "classical",
  "fail_if_success",
  "focus",
  "iterate",
  "repeat",
  "repeat'",
  "repeat1",
  "repeat1'",
  "show_term",
  "try",
  "with_reducible",
  "with_reducible_and_instances",
  "with_unfolding_all",
];

// Words of the language that name a constructor too
const NAMES = ["by", "calc", "do", "for", "fun", "have", "if", "let", "match", "show", "suffices", "unless", "while"];

// And the ones that take a list with commas
const TAKES_LIST = [
  "cases",
  "casesm",
  "choose",
  "constructorm",
  "exists",
  "existsi",
  "fun_cases",
  "fun_induction",
  "generalize",
  "induction",
  "interval_cases",
  "rcases",
  "rename",
  "use",
  "use!",
];

const sep1 = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

// `a; b`, or a line under the other
const lines = ($, rule) => seq(repeat1(choice(seq(rule, $._line), seq(rule, ";", optional($._line)))), optional(rule));
const block = ($, start, rule) => seq(start, choice(rule, lines($, rule)), $._end);

const does = $ => [alias($._do, "do"), field("body", alias($.do_body, $.body)), $._closed];

module.exports = grammar({
  name: "lean",

  externals: $ => [
    // Each of these has nothing in it
    $._command,
    $._line,
    $._value_start,
    $._body_start,
    $._block_start,
    $._tactics_start,
    $._bars_start,
    $._steps_start,
    $._braces_start,
    $._let_start,
    // From a `for` to its `do`
    $._header_start,
    $._end,
    $._empty,
    // `mk ::`, before the fields
    $._named,
    // `deriving A`, and not `deriving instance A for B`
    $._deriving,
    // After what closes, so what is inside is the same parser wherever it is
    $._closed,
    // These end what is open, where they can't be a part of it
    "|",
    ",",
    "at",
    "catch",
    "decreasing_by",
    "else",
    "finally",
    "then",
    "termination_by",
    "using",
    "where",
    "with",
    $._do,
    // `|` in `|a|`
    $._absolute_start,
    $._absolute_bar,
    $._absolute_end,
    "<;>",
    ":",
    ":=",
    // `a := b` in a `do`, which isn't what a `let` or a type has
    $._assigns,
    // `:term*` after `$(a)`
    $._suffix,
    // `n !`
    $._factorial,
    // `⨁ f`, and not `⨁ i, f i`
    $._biproduct,
    $._comment_rest,
    $._jsx_rest,
    $._recovering,
  ],

  extras: $ => [/\s/, $.line_comment, $.block_comment, $.token_name],

  word: $ => $.identifier,

  reserved: {
    global: _ => [
      "at",
      "by",
      "calc",
      "deriving",
      "do",
      "else",
      "for",
      "from",
      "fun",
      "have",
      "if",
      "in",
      "let",
      "match",
      "show",
      "suffices",
      "then",
      "unless",
      "using",
      "where",
      "while",
      "with",
    ],
  },

  conflicts: $ => [
    [$.deriving],
    [$._any_command, $._operand],
    [$.command, $._operand],
    [$._word_of_tactic],
    [$._word, $._options],
    [$.termination],
    [$._operand, $.quotation],
    [$.attribute, $.dot],
  ],

  rules: {
    source_file: $ => repeat(seq($._command, $._any_command)),

    line_comment: _ => token(prec(1, /--[^\n]*/)),
    block_comment: $ => seq("/-", $._comment_rest),
    // `by%$a`, which names a token in a macro
    token_name: _ => token(prec(1, /%\$[a-zA-Z]+/)),
    doc_comment: $ => seq("/--", $._comment_rest),
    module_doc: $ => seq("/-!", $._comment_rest),

    // Commands

    _any_command: $ =>
      choice(
        $.module_doc,
        $.command,
        seq($.splice, optional(seq("in", field("command", $._any_command)))),
        $._known_command,
      ),
    _known_command: $ =>
      choice(
        $.declaration,
        $.structure,
        $.inductive,
        $.derivation,
        alias(choice($.known_command, $.spelling, $.initialize, $.variables), $.command),
      ),

    _before: $ => repeat1(choice($.doc_comment, $.attributes, $.modifier)),
    modifier: $ => choice(...MODIFIERS, seq("scoped", token.immediate("["), $.identifier, "]")),

    attributes: $ => seq("@[", sep1(optional($.attribute), ","), "]"),
    attribute: $ =>
      seq(
        repeat(choice("local", "scoped", alias("-", $.operator))),
        field(
          "name",
          choice(
            $.splice,
            alias(choice($.identifier, "class", "instance", "macro", "syntax", "deriving", "notation"), $.identifier),
          ),
        ),
        repeat(choice($.term, $.doc_comment, alias(".", $.operator))),
      ),

    declaration: $ =>
      prec.right(
        seq(
          optional($._before),
          choice(...DECLARES),
          optional($._head),
          optional($.type),
          optional($._value),
          repeat($._after),
        ),
      ),

    structure: $ =>
      prec.right(
        seq(
          optional($._before),
          choice("structure", "class"),
          $._head,
          optional($.type),
          optional(seq("extends", sep1(seq($.term, optional($.type)), ","))),
          optional(
            seq(
              choice(":=", "where"),
              optional(seq($._named, optional($._before), field("constructor", $.identifier), "::")),
              $.fields,
              $._closed,
            ),
          ),
          optional($.deriving),
        ),
      ),

    inductive: $ =>
      prec.right(
        seq(
          optional($._before),
          choice("inductive", "coinductive", seq("class", "inductive")),
          $._head,
          optional($.type),
          optional(choice(":=", "where")),
          optional(seq($.constructors, $._closed)),
          optional($.computed_fields),
          optional($.deriving),
        ),
      ),

    // `with⏎  size : T → Nat⏎    | .a => 1`
    computed_fields: $ => seq("with", $.fields, $._closed),

    constructors: $ => seq($._bars_start, repeat1($.constructor), $._end),
    constructor: $ =>
      seq(
        optional($.doc_comment),
        "|",
        optional($._before),
        choice($._head, seq(alias(choice(...NAMES), $.identifier), optional($._head))),
        optional($.type),
      ),

    // Any other: what is said to it is a row, with all that a command can have in it
    command: $ =>
      prec.right(
        seq(
          optional($._before),
          field("name", $.identifier),
          repeat($._word_of_command),
          optional(seq("in", field("command", $._any_command))),
        ),
      ),
    // `recommended_spelling "or" for "∨" in [Or]`
    spelling: $ =>
      seq(
        optional($._before),
        field("name", alias("recommended_spelling", $.identifier)),
        $.string,
        alias("for", $.word),
        $.string,
        alias("in", $.word),
        $.list,
      ),
    variables: $ =>
      prec.right(
        seq(
          optional($._before),
          field("name", alias("variable", $.identifier)),
          $._head,
          optional(seq("in", field("command", $._any_command))),
        ),
      ),
    // It has the lines of a `do`
    initialize: $ =>
      seq(
        optional($._before),
        field("name", alias(choice("builtin_initialize", "initialize"), $.identifier)),
        field("body", choice(alias($.do_body, $.body), alias($.initial_value, $.body))),
        $._closed,
      ),
    initial_value: $ => seq($._block_start, alias($.initial, $.assignment), $._end),
    initial: $ =>
      seq($._operand, $.type, $._left_arrow, field("body", alias($.value_body, $.body)), $._closed),
    // `deriving instance A for B`
    derivation: $ =>
      seq("deriving", optional($._before), "instance", sep1($._head, ","), "for", sep1($._head, ",")),
    known_command: $ =>
      prec.right(
        seq(
          optional($._before),
          field("name", choice($.command_name, alias(choice(...COMMANDS), $.command_name))),
          optional(alias("private", $.modifier)),
          repeat($._word_of_command),
          optional(seq("in", field("command", $._any_command))),
        ),
      ),
    command_name: _ => /#[a-z_]+[!?]?/,

    _word_of_command: $ =>
      choice(
        $.term,
        $.type,
        ",",
        $.doc_comment,
        $._alternatives,
        $._assigned,
        seq("=>", $._body),
        alias(choice("at", "using", "with"), $.word),
        prec.right(seq($.where, optional($.deriving))),
      ),

    // What a declaration has after its value
    _after: $ => choice($.where, $.deriving, $.termination),
    where: $ => prec.right(seq("where", $.fields, $._closed, optional(seq("finally", $._tactics)))),
    deriving: $ => seq($._deriving, "deriving", sep1($.term, ",")),
    termination: $ =>
      choice(
        seq("termination_by", optional($.term), optional(seq("=>", $._body))),
        seq("decreasing_by", $._tactics),
      ),

    // `f.{u} (a : T) [B a]` in what is declared, `⟨a, b⟩` and `some a` in a `let`
    _head: $ => repeat1(choice($._operand, $.operator, alias($._others, $.word))),

    type: $ => prec.right(seq(":", optional(choice($.term, $._let_block)))),

    _value: $ => choice($._assigned, $._alternatives),
    _assigned: $ => seq(":=", field("body", alias($.value_body, $.body)), $._closed),
    _bound: $ => seq($._left_arrow, field("body", alias($.value_body, $.body)), $._closed),
    _left_arrow: $ => alias(choice("←", "<-"), $.operator),

    // The fields of a structure, and what a `where` defines
    fields: $ => choice(block($, $._block_start, $.field), $._empty),
    field: $ =>
      seq(
        optional($._before),
        optional("rec"),
        sep1($._head, ","),
        optional($.type),
        optional(choice($._assigned, $._alternatives, $.where)),
        repeat($.termination),
      ),

    // Terms

    // One by one, or many with `;`
    value_body: $ => choice(block($, $._value_start, $._statement), $._empty),
    body: $ => choice(block($, $._body_start, $._statement), $._empty),
    do_body: $ => choice(block($, $._block_start, $._statement), $._empty),
    _body: $ => seq(field("body", $.body), $._closed),

    _statement: $ => choice($.let, $.suffices, $.assignment, $.term),

    // `let a := b`, `have a : b`, `suffices a from b`
    let: $ =>
      prec.right(
        seq(
          choice("have", "have'", "haveI", "haveI'", "let", "let'", "letI", "letI'", "let_expr"),
          choice(seq("rec", optional($._before), $._head), seq(optional("mut"), optional($._head))),
          optional($.type),
          optional(choice(seq(choice($._assigned, $._bound), optional(seq("|", $._body))), $._alternatives)),
          repeat($.termination),
        ),
      ),
    suffices: $ => prec.right(seq("suffices", $.term, optional($.type))),
    assignment: $ =>
      prec.right(
        seq(
          $._operand,
          choice(alias($._assigns, ":="), $._left_arrow),
          field("body", alias($.value_body, $.body)), $._closed,
          optional(seq("|", $._body)),
        ),
      ),

    // `f <| let a := b; c`
    _let_block: $ => seq($.let_block, $._closed),
    let_block: $ => block($, $._let_start, $._statement),

    term: $ => prec.right(seq($._word, repeat(choice($._word, $._let_block)))),
    _word: $ => choice($._operand, $.application, $.message, $.operator, $._opens, $.word),
    word: $ => choice("break", "continue", "from", "return", $._parser, $._others),
    // `leading_parser:max "a"`
    _parser: _ => token(prec(1, /(leading|trailing)_parser(:[a-zA-Z0-9]+)*/)),
    _others: _ => token(prec(1, "..")),

    application: $ =>
      prec.right(
        1,
        seq(
          field("function", $._operand),
          choice(seq($._arguments, optional($._opens)), $._opens),
        ),
      ),
    // By hand, as in a `repeat` the call would end after the first
    _arguments: $ => prec.right(1, seq(field("argument", $._operand), optional($._arguments))),

    // `throwError "a {b}"`
    message: $ =>
      prec(
        2,
        seq(
          choice(
            alias($._speaker, $.identifier),
            // `trace[a] "b {c}"`
            $.index,
          ),
          alias($.message_string, $.interpolated_string),
          $._closed,
        ),
      ),
    _speaker: _ => choice("dbg_trace", "println!", "reportIssue!", "throwError"),

    _operand: $ =>
      choice(
        $.identifier,
        alias($._speaker, $.identifier),
        $.hole,
        $.dot_identifier,
        $.number,
        $.name,
        $.dot,
        $.splice,
        alias($.long_splice, $.splice),
        $.prefixed,
        $.postfixed,
        $.projection,
        $.index,
        $.universes,
        seq($._closing_operand, $._closed),
      ),
    _closing_operand: $ =>
      choice(
        $.string,
        $.interpolated_string,
        $.jsx,
        $.character,
        $.quotation,
        $.absolute,
        $.anonymous,
        $.parens,
        $.list,
        $.braces,
      ),

    // `λ_ X` is of the monoidal categories
    identifier: _ => token(new RustRegex(`${NAME}|λ_`)),
    hole: _ => choice("_", token(new RustRegex(`\\?_|\\?${PART}`))),
    dot_identifier: _ => token(new RustRegex(`\\.${NAME}`)),
    dot: _ => choice("·", "."),

    prefixed: $ => prec.right(10, seq(alias($._prefix, $.operator), choice($._operand, seq($.fun, $._closed)))),
    postfixed: $ =>
      prec(
        11,
        seq($._operand, alias(choice(token.immediate(new RustRegex(`${MARKS}+`)), $._factorial), $.operator)),
      ),
    projection: $ =>
      prec(
        11,
        seq(
          $._operand,
          token.immediate(prec(1, ".")),
          field(
            "field",
            choice(
              alias(token.immediate(new RustRegex(NAME)), $.identifier),
              alias(token.immediate(/[0-9]+/), $.number),
              $.splice,
              alias($.long_splice, $.splice),
            ),
          ),
        ),
      ),
    index: $ =>
      prec.right(11, seq($._operand, $._in_index, $._closed, optional(token.immediate(prec(1, /[!?']/))))),
    _in_index: $ => seq(token.immediate(prec(1, "[")), repeat($._piece), "]"),
    universes: $ => prec(11, seq(choice($.identifier, $.splice), $._in_universes, $._closed)),
    _in_universes: $ => seq(token.immediate(prec(1, ".{")), repeat($._piece), "}"),

    parens: $ => choice(seq("(", repeat($._piece), ")"), seq("⦃", repeat($._piece), "⦄")),
    list: $ => seq(choice("[", "#["), repeat($._piece), "]"),
    anonymous: $ =>
      choice(
        seq("⟨", repeat($._piece), "⟩"),
        seq("‹", repeat($._piece), "›"),
        seq("⟦", repeat($._piece), "⟧"),
        seq("⟪", repeat($._piece), "⟫"),
        seq("⟮", repeat($._piece), "⟯"),
        seq("⁅", repeat($._piece), "⁆"),
        seq("⌊", repeat($._piece), "⌋"),
        seq("⌈", repeat($._piece), "⌉"),
      ),
    absolute: $ => seq(choice($._absolute_bar, seq($._absolute_start, "|")), $.term, $._absolute_end),
    braces: $ => seq("{", choice(seq($._braces_start, repeat($._item), $._end), $._empty), "}"),

    _piece: $ =>
      choice(
        $.term,
        $._let_block,
        $.type,
        $._assigned,
        ",",
        "|",
        ";",
        "in",
        alias(choice("at", "using"), $.word),
        seq("with", choice(seq($.updates, $._closed), $._empty)),
      ),
    // `{ a with b := c }`
    updates: $ => seq($._steps_start, repeat1($._item), $._end),
    // A line with nothing after it would never end
    _item: $ => seq(optional($._line), $._piece),

    // A sign of two that are as long is the one that is first here
    _prefix: _ => /[↑⇑↥@√#]|!+/,
    _quantifier: _ => token(new RustRegex("[∀∃∑∏⨆⨅⋃⋂∫∬∭∮∯∰⨍⨁⨂ΣΠ][!'*ᶠᵐₘₗ⁻ʳ]*|∫ᶜ|Π₀|∫⋯∫⁻?_?")),
    operator: $ => choice($._signs, $._biproduct, "''", "#'", $._range, $._prefix, "$", seq($._signs_of, $._closed)),
    // `a...=b`
    _range: _ => token(prec(1, /<?\.\.\.[=<]?/)),
    _signs_of: $ => seq($._signs, token.immediate("["), repeat($._piece), "]"),
    _signs: _ => token(new RustRegex(`[-+*/<>=!&^%~\\\\|$@#?:]+|[${SIGN}&&[^\\x00-\\x7f·${LETTER}]]${MARKS}*`)),

    // What opens something that goes up to where the term ends
    _opens: $ => choice($.quantifier, $.show, $.with_option, $.matches, seq($._closing, $._closed)),
    _closing: $ =>
      choice($.fun, $.if, $.match, $.do, $.by, $.for, $.while, $.unless, $.repeat, $.try, $.calc),

    fun: $ =>
      seq(
        choice("fun", "λ"),
        choice(seq(optional($._head), optional($.type), choice("=>", "↦"), $._body), $._alternatives, $.splice),
      ),

    quantifier: $ => prec.right(seq($._quantified, choice($.term, $._let_block))),
    _quantified: $ =>
      seq(
        field("sign", alias($._quantifier, $.operator)),
        choice(repeat1($._operand), $.operator),
        optional($.type),
        repeat(seq(choice("in", "with", $.operator), $.term)),
        ",",
      ),

    if: $ =>
      prec.right(
        seq(choice("if", "bif"), $._condition, "then", $._body, optional(seq("else", $._body))),
      ),
    _condition: $ =>
      choice(
        seq($.term, optional($.type)),
        seq("let", $._head, choice(":=", $._left_arrow), $.term),
      ),

    match: $ => prec.right(seq(choice("match", "match_expr"), $._matched, "with", optional($._alternatives))),
    _matched: $ => sep1(seq($.term, optional($.type)), ","),
    _alternatives: $ => seq($.alternatives, $._closed),
    alternatives: $ => seq($._bars_start, repeat1($.alternative), $._end),
    alternative: $ => prec.right(seq(repeat1(seq("|", $._patterns)), optional(seq("=>", $._body)))),
    _patterns: $ => sep1(seq($.term, optional($.type)), ","),

    do: $ => seq("do", field("body", alias($.do_body, $.body)), $._closed),
    by: $ => seq("by", $._tactics),
    for: $ =>
      seq(
        "for",
        $._header_start,
        sep1(seq($._head, optional($.type), "in", choice($.term, $._let_block)), ","),
        ...does($),
      ),
    while: $ => seq("while", $._header_start, $._condition, ...does($)),
    unless: $ => seq("unless", $._header_start, $.term, ...does($)),
    repeat: $ => seq("repeat", field("body", alias($.do_body, $.body)), $._closed),
    try: $ =>
      prec.right(
        seq(
          "try",
          field("body", alias($.do_body, $.body)), $._closed,
          repeat(seq("catch", choice(seq($._head, optional($.type), "=>", $._body), $._alternatives))),
          optional(seq("finally", field("body", alias($.do_body, $.body)), $._closed)),
        ),
      ),
    show: $ => prec.right(seq("show", $.term)),
    calc: $ => seq("calc", choice(seq($._steps_start, choice($.step, lines($, $.step)), $._end), $._empty)),
    step: $ => seq($.term, optional($._assigned)),
    with_option: $ => prec.right(seq($._options, choice($.term, $._let_block))),
    matches: $ => seq("matches", $._body_start, sep1($.term, "|"), $._end),
    _options: $ => seq(choice("open", "set_option"), repeat1($._operand), "in"),

    // Tactics

    _tactics: $ => seq(field("body", $.tactics), $._closed),
    tactics: $ => choice(block($, $._tactics_start, $._tactic), $._empty),
    _tactic: $ => prec.right(sep1($._one_tactic, alias("<;>", $.operator))),
    _one_tactic: $ =>
      choice(
        $.let,
        $.suffices,
        $.tactic,
        $.hole,
        alias($.long_splice, $.splice),
        $.show,
        alias($.tactic_with_option, $.with_option),
        seq($._closing_tactic, $._closed),
      ),
    _closing_tactic: $ =>
      choice(
        $.calc,
        $.combined,
        $.bullet,
        $.first,
        $.group,
        alias($.tactic_if, $.if),
        alias($.tactic_match, $.match),
      ),

    tactic: $ =>
      prec.right(
        choice(
          seq(
            field("name", choice($.identifier, $.command_name, $.splice)),
            repeat(choice($._word_of_tactic, $.doc_comment)),
          ),
          seq(field("name", alias(choice(...TAKES_LIST), $.identifier)), repeat(choice($._word_of_tactic, ","))),
          seq(
            field("name", alias("intro", $.identifier)),
            choice(repeat($._word_of_tactic), $._tactic_alternatives),
          ),
          seq(
            field("name", alias("case", $.identifier)),
            sep1($._with_patterns, "|"),
            optional(choice(seq("=>", $._tactics), $._assigned)),
          ),
          seq(field("name", alias("success_if_fail_with_msg", $.identifier)), $._operand, $._tactics),
          seq(
            field("name", alias("obtain", $.identifier)),
            sep1($._head, "|"),
            optional($.type),
            optional(seq($._assigned, repeat(seq(",", $.term)))),
          ),
        ),
      ),
    _word_of_tactic: $ =>
      choice(
        $.term,
        $.type,
        $._assigned,
        "in",
        seq("=>", $._tactics),
        "at",
        "using",
        seq(
          "with",
          choice(
            $._tactic_alternatives,
            seq(sep1($._with_patterns, choice("|", "at")), optional($._tactic_alternatives)),
          ),
        ),
      ),
    _with_patterns: $ => prec.right(sep1(seq($.term, optional($.type)), ",")),

    combined: $ =>
      prec.right(seq(field("name", alias(choice(...COMBINES), $.identifier)), optional($.number), $._tactics)),
    bullet: $ => seq(choice("·", "."), $._tactics),
    group: $ => choice(seq("(", $._tactics, ")"), seq("{", $._tactics, "}"), seq("[", sep1($._tactics, ","), "]")),
    first: $ =>
      seq(
        field("name", alias(choice("attempt_all", "attempt_all_par", "first", "first_par", "solve"), $.identifier)),
        choice(seq($._bars_start, repeat1($.choice), $._end), alias($.long_splice, $.splice)),
      ),
    choice: $ => seq("|", $._tactics),

    tactic_if: $ =>
      prec.right(
        seq("if", $._condition, "then", $._tactics, optional(seq("else", $._tactics))),
      ),
    tactic_match: $ =>
      prec.right(seq("match", $._matched, "with", optional($._tactic_alternatives))),
    _tactic_alternatives: $ => seq(field("alternatives", alias($.tactic_alternatives, $.alternatives)), $._closed),
    tactic_alternatives: $ =>
      seq($._bars_start, repeat1(alias($.tactic_alternative, $.alternative)), $._end),
    tactic_alternative: $ => prec.right(seq(repeat1(seq("|", $._patterns)), optional(seq("=>", $._tactics)))),
    tactic_with_option: $ => prec.right(seq($._options, $._tactic)),

    // Literals

    number: _ => /0[xX][0-9a-fA-F_]+|0[bB][01_]+|0[oO][0-7_]+|[0-9][0-9_]*(\.[0-9][0-9_]*)?([eE][+-]?[0-9]+)?/,
    character: $ => seq("'", choice(token.immediate(/[^\\'\n]/), $.escape), token.immediate("'")),
    string: $ =>
      choice(
        seq('"', repeat(choice(alias($._in_string, $.string_content), $.escape)), token.immediate('"')),
        alias(token(/r"[^"]*"|r#"([^"]|"[^#])*"#|r##"([^"]|"[^#]|"#[^#])*"##/), $.string_content),
      ),
    _in_string: _ => token.immediate(prec(2, /[^"\\]+/)),
    escape: _ => token.immediate(/\\(x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|\r?\n[ \t]*|[^xu\n])/),
    jsx: $ => seq("jsx%{", $._jsx_rest),
    interpolated_string: $ =>
      seq(
        token(new RustRegex(`[a-zA-Z_][${REST}]*!"`)),
        repeat(choice(alias($._in_interpolated, $.string_content), $.escape, $.interpolation)),
        token.immediate('"'),
      ),
    message_string: $ =>
      seq(
        '"',
        repeat(choice(alias($._in_interpolated, $.string_content), $.escape, $.interpolation)),
        token.immediate('"'),
      ),
    _in_interpolated: _ => token.immediate(prec(2, /[^"\\{]+/)),
    interpolation: $ => seq(token.immediate("{"), repeat($._piece), "}"),

    name: _ => token(new RustRegex(`\`\`?(${NAME}|\\$${SPLICED})`)),
    quotation: $ =>
      choice(
        seq(
          choice("`(", "``(", "`["),
          optional($.category),
          choice(
            repeat(choice($._piece, alias("where", $.word))),
            seq(optional($.splice), repeat1($._known_command)),
          ),
          choice(")", "]"),
        ),
        seq(alias(token(/`\(command\s*\|/), "`("), choice($._any_command, repeat1($._piece)), ")"),
        // `(visibility| private)`
        seq("`(", $.category, choice($.modifier, $.attributes), ")"),
        seq(alias(token(/`\((tactic|conv)(Seq)?\s*\|/), "`("), $._tactics, ")"),
      ),
    category: _ => token.immediate(/[a-zA-Z.]+\s*\|/),
    // `$a`, `$a:term`, `$as,*`, `$(a)`, `$[$a:term]*`
    splice: _ => token(new RustRegex(`\\$\\$?${SPLICED}(:[a-zA-Z]+(\\.[*+])?)?(${MANY})?`)),
    long_splice: $ =>
      prec.right(
        seq($._in_splice, $._closed, optional($._suffix)),
      ),
    _in_splice: $ => choice(seq("$(", repeat($._piece), ")"), seq("$[", repeat($._piece), "]")),
  },
});
