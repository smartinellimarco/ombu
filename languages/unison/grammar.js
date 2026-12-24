// https://www.unison-lang.org/docs/language-reference/
// https://github.com/unisonweb/unison/blob/trunk/unison-syntax/src/Unison/Syntax/Lexer/Unison.hs
// https://github.com/unisonweb/unison/blob/trunk/unison-syntax/src/Unison/Syntax/TermParser.hs

const PREC = {
  or: 1,
  and: 2,
  infix: 3,
  access: 4,
};

const LETTER = "_\\p{L}\\u{1f400}-\\u{1faff}";
const NAME = `[${LETTER}][${LETTER}\\p{N}!']*`;
const ANY = "[!$%^&*\\-=+<>~\\\\/|:]";

// Any signs but `!`, `&&`, `->`, `:`, `=`, `|` and `||`, which are of the language
const SIGNS =
  "[$%^&*\\-+<>~\\\\/]|-[!$%^&*\\-=+<~\\\\/|:]|&[!$%^*\\-=+<>~\\\\/|:]|\\|[!$%^&*\\-=+<>~\\\\/:]|" +
  `[!$%^*=+<>~\\\\/:]${ANY}|${ANY}${ANY}${ANY}+`;
const PATH = `\\.?(${NAME}\\.)+|\\.`;

const list1 = (rule, separator) => seq(rule, repeat(seq(separator, rule)));
const list = (rule, separator) => optional(list1(rule, separator));

// `[1, , 2,]` is a list of two
const loose = rule => seq(optional(rule), repeat(seq(",", optional(rule))));

// What is a line of a block, or many with `;`
const lines = ($, rule) => seq(list1(rule, $._end), optional($._semicolons));

module.exports = grammar({
  name: "unison",

  externals: $ => [
    $._newline,
    $._block_start,
    $._body_start,
    $._block_end,
    $._definition,
    $._function,
    $.doc_block,
    "else",
    "if",
    $._recovering,
  ],

  extras: $ => [/\s/, $.comment, $.fold],

  word: $ => $.regular_identifier,

  reserved: {
    global: _ => [
      "ability",
      "cases",
      "do",
      "else",
      "false",
      "forall",
      "handle",
      "if",
      "let",
      "match",
      "termLink",
      "then",
      "true",
      "type",
      "typeLink",
      "use",
      "where",
      "with",
    ],
  },

  conflicts: $ => [[$.rewrite_type, $._wordy], [$.term_declaration]],

  rules: {
    unison: $ => optional(lines($, $._item)),

    _end: $ => choice($._newline, seq($._semicolons, optional($._newline))),

    _semicolons: _ => repeat1(";"),

    _item: $ =>
      choice(
        $._statement,
        $.ability_declaration,
        $.namespace_pragma,
        $.test_watch_expression,
        $.type_declaration,
        $.watch_expression,
      ),

    _statement: $ => choice($._term, $.annotated, $.destructuring_bind, $.term_declaration, $.use_clause),

    block: $ => seq($._block_start, lines($, $._statement), $._block_end),

    _body: $ => seq($._body_start, lines($, $._statement), $._block_end),

    namespace_pragma: $ => seq("namespace", $.namespace),

    use_clause: $ => seq("use", $.namespace, repeat($._name)),

    namespace: $ => $._name,

    // > x + 1
    watch_expression: $ => seq(">", choice($._term, $.term_declaration)),

    // test> it.works = check (1 == 1)
    test_watch_expression: $ => seq($.watch_kind, choice($._term, $.term_declaration)),

    watch_kind: _ => new RegExp(`${NAME}(\\.${NAME})*>`, "u"),

    // Definitions
    term_declaration: $ =>
      choice($.term_definition, seq($.type_signature, optional(prec.dynamic(1, seq($._newline, $.term_definition))))),

    type_signature: $ => seq(field("term_name", $._defined), ":", $.term_type),

    term_definition: $ =>
      seq(
        $._definition,
        choice(
          seq(field("name", $._defined), repeat(field("param", $.regular_identifier))),
          seq(field("param", $.regular_identifier), field("name", $._infix), field("param", $.regular_identifier)),
        ),
        "=",
        field("body", optional(alias($._body, $.block))),
      ),

    destructuring_bind: $ =>
      seq(
        $._definition,
        choice($.as_pattern, $.parenthesized_or_tuple_pattern, $.record_pattern),
        "=",
        field("body", optional(alias($._body, $.block))),
      ),

    type_declaration: $ =>
      seq(
        optional($._modifier),
        "type",
        $.type_constructor,
        optional(choice(seq("=", optional(choice(list1($.data_constructor, "|"), $.record))), $.gadt)),
      ),

    _modifier: $ => choice("structural", seq("unique", optional($.guid))),

    guid: $ => seq("[", /[^\]\s]+/, "]"),

    type_constructor: $ => seq($.type_name, repeat(alias($.regular_identifier, $.type_argument))),

    type_name: $ => $._name,

    data_constructor: $ => seq($._defined, repeat($._type_part)),

    // { x : Nat, y : Text | rest }
    record: $ => seq("{", list1($.record_field, ","), optional(","), optional(seq("|", $._type)), "}"),

    record_field: $ => seq(alias($.regular_identifier, $.field_name), ":", $.term_type),

    gadt: $ => seq("where", optional($._constructors)),

    ability_declaration: $ =>
      seq(
        optional($._modifier),
        "ability",
        alias($.type_name, $.ability_name),
        repeat(alias($.regular_identifier, $.type_argument)),
        "where",
        optional($._constructors),
      ),

    _constructors: $ => seq($._block_start, lines($, $.constructor), $._block_end),

    constructor: $ => seq($.constructor_name, ":", $.term_type),

    constructor_name: $ => $._name,

    // Types
    term_type: $ => $._type,

    _type: $ => seq(optional($.forall), list1($._type_operand, "->")),

    forall: $ => seq(choice("forall", "∀"), repeat($.regular_identifier), "."),

    _type_operand: $ => choice(repeat1($._type_part), seq(repeat($._type_part), $.delayed)),

    delayed: $ => seq("'", $._type_operand),

    _type_part: $ =>
      choice(
        $._reference,
        $.effects,
        $.record,
        $.sequence_type,
        $.tuple_or_parenthesized_type,
        $.unit,
      ),

    effects: $ => seq("{", list($.effect, ","), "}"),

    effect: $ => $._type,

    sequence_type: $ => seq("[", $._type, "]"),

    tuple_or_parenthesized_type: $ => seq("(", list1($._type, ","), ")"),

    // Terms
    _term: $ => choice($._expression, $.literal_function),

    annotated: $ => seq($._term, ":", $.term_type),

    literal_function: $ => seq($._function, repeat1($._defined), "->", $._term),

    _expression: $ => choice($._leaf, $.function_application, $.infix_application),

    infix_application: $ =>
      choice(
        ...[
          [PREC.or, alias("||", $.operator)],
          [PREC.and, alias("&&", $.operator)],
          [PREC.infix, $._infix],
        ].map(([precedence, operator]) =>
          prec.left(
            precedence,
            seq(field("left", $._expression), field("operator", operator), field("right", $._expression)),
          ),
        ),
      ),

    function_application: $ => seq(field("function", $._leaf), repeat1($._leaf)),

    _leaf: $ =>
      choice(
        $._literal,
        $._reference,
        $.bang,
        $.delay_block,
        $.delay_quote,
        $.doc_block,
        $.exp_if,
        $.exp_let,
        $.force,
        $.handler,
        $.literal_list,
        $.literal_termlink,
        $.literal_typelink,
        $.match_expression,
        $.match_expression_lambda,
        $.parenthesized_operator,
        $.record_access,
        $.record_literal,
        $.record_section,
        $.rewrite_block,
        $.tuple_or_parenthesized,
      ),

    _reference: $ => choice(seq($._wordy, optional($.hash_qualifier)), $.built_in_hash),

    // `f()` is `f ()`
    force: $ => seq($._wordy, alias(token.immediate(prec(1, "()")), $.unit)),

    bang: $ => seq("!", $._leaf),

    delay_quote: $ => seq("'", $._leaf),

    delay_block: $ => seq("do", optional($.block)),

    exp_let: $ => seq("let", optional($.block)),

    exp_if: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $._expression),
          "then",
          field("consequence", $.block),
          repeat($.else_if),
          optional(seq("else", field("alternative", $.block))),
        ),
      ),

    // An `if` in the line of an `else` opens no block
    else_if: $ =>
      seq("else", "if", field("condition", $._expression), "then", field("consequence", $.block)),

    handler: $ => seq("handle", $.block, "with", $.block),

    match_expression: $ => seq("match", field("scrutinee", $._expression), "with", optional($._cases)),

    match_expression_lambda: $ => seq("cases", optional($._cases)),

    _cases: $ => seq($._block_start, lines($, $.pattern_case), $._block_end),

    pattern_case: $ =>
      seq(list1($._pattern, ","), choice(seq("->", field("body", $.block)), repeat1($.guarded_block))),

    guarded_block: $ => seq("|", $.guard, "->", field("body", $.block)),

    guard: $ => choice("otherwise", $._expression),

    literal_list: $ => seq("[", loose(choice($._term, $.annotated)), "]"),

    tuple_or_parenthesized: $ => seq("(", list1(choice($._term, $.annotated), ","), ")"),

    record_literal: $ => seq("{", list($.record_entry, ","), "}"),

    record_entry: $ => seq(alias($.regular_identifier, $.field_name), ":", $._term),

    // r@x, r@x.set and r@{ x: @x + 1 }
    record_access: $ =>
      prec.left(
        PREC.access,
        seq($._leaf, token.immediate("@"), choice(alias($._wordy, $.field_name), $.record_literal)),
      ),

    record_section: $ => seq("@", alias($._wordy, $.field_name)),

    literal_termlink: $ => seq("termLink", choice($._reference, $.operator, $.parenthesized_operator)),

    literal_typelink: $ => seq("typeLink", $._reference),

    // @rewrite term x + 1 ==> Nat.increment x
    rewrite_block: $ =>
      seq(
        "@rewrite",
        $._block_start,
        lines($, choice($.rewrite_case, $.rewrite_term, $.rewrite_type)),
        $._block_end,
      ),

    rewrite_term: $ => seq("term", $._term, "==>", $._term),

    rewrite_case: $ => seq("case", $._pattern, "==>", $._pattern),

    rewrite_type: $ =>
      seq("signature", optional(seq(repeat1($.regular_identifier), ".")), $._type, "==>", $._type),

    // Patterns
    _pattern: $ => choice($._pattern_leaf, $.constructor_pattern, $.infix_pattern),

    infix_pattern: $ => prec.left(PREC.infix, seq($._pattern, $.operator, $._pattern)),

    constructor_pattern: $ => seq($._reference, repeat1($._pattern_leaf)),

    _pattern_leaf: $ =>
      choice(
        $._literal,
        $._reference,
        $.as_pattern,
        $.effect_pattern,
        $.literal_list_pattern,
        $.parenthesized_or_tuple_pattern,
        $.record_pattern,
      ),

    as_pattern: $ => seq($.regular_identifier, choice("@", token.immediate("@")), $._pattern_leaf),

    literal_list_pattern: $ => seq("[", loose($._pattern), "]"),

    parenthesized_or_tuple_pattern: $ => seq("(", list1($._pattern, ","), ")"),

    record_pattern: $ =>
      seq("{", list1(seq(alias($.regular_identifier, $.field_name), ":", $._pattern), ","), "}"),

    // { a } and { Store.get -> k }
    effect_pattern: $ => seq("{", $._pattern, optional(seq("->", $._pattern)), "}"),

    // Names
    _name: $ => choice($._wordy, $.operator),

    _wordy: $ =>
      choice($.regular_identifier, seq($.path, alias(token.immediate(new RegExp(NAME, "u")), $.regular_identifier))),

    // `a : Nat` is the signature of `a`
    _defined: $ => prec(1, choice($._wordy, $.parenthesized_operator)),

    parenthesized_operator: $ =>
      seq("(", choice($.operator, alias(choice("&&", "||"), $.operator)), optional($.hash_qualifier), ")"),

    // a + b, a Nat.+ b and a `plus` b
    _infix: $ => choice(seq($.operator, optional($.hash_qualifier)), $.infix_name),

    infix_name: $ => seq("`", $._wordy, "`"),

    // Tokens
    regular_identifier: _ => new RegExp(NAME, "u"),

    path: _ => new RegExp(PATH, "u"),

    // ++, Nat.+ and `.`
    operator: _ => new RegExp(`(${PATH})?(${SIGNS}|\`[.!$%^&*\\-=+<>~\\\\/|:]+\`)`, "u"),

    hash_qualifier: _ => token.immediate(/#[a-zA-Z0-9]+(\.[a-z0-9]+)?(#\w+)?/),

    built_in_hash: _ => /##[^\s()\[\]{},]+/,

    _literal: $ =>
      choice(
        $.float,
        $.int,
        $.literal_boolean,
        $.literal_byte,
        $.literal_char,
        $.literal_hex,
        $.literal_text,
        $.nat,
        $.unit,
      ),

    unit: _ => "()",

    nat: _ => /\d+/,

    int: _ => /[+-]\d+/,

    float: _ => /[+-]?\d+(\.\d+([eE][+-]?\d+)?|[eE][+-]?\d+)/,

    literal_byte: _ => /0xs[0-9a-fA-F]+/,

    literal_hex: _ => /0(x[0-9a-fA-F]+|o[0-7]+|b[01]+)/,

    literal_boolean: _ => choice("false", "true"),

    literal_char: _ => /\?(\\.|[^\\])/,

    literal_text: _ => choice(/"([^"\\\n]|\\.)*"/, /"""([^"]|"[^"]|""[^"])*"""/),

    // {- a {- b -} -}
    comment: _ =>
      token(prec(1, choice(/--.*/, /\{-([^{-]|\{[^-]|-+[^}-]|\{-([^-]|-+[^}-])*-+\})*-+\}/))),

    // All that is below a `---`
    fold: _ => token(prec(2, /---[ \t]*\r?\n(.|\r?\n)*/)),
  },
});
