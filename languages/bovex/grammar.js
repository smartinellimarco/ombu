// http://tom7.org/bovex/, and its parser: https://sourceforge.net/p/tom7misc/svn/HEAD/tree/trunk/rephrase/
//
// A Standard ML where `[text [expression] text]` is a value.
const list = (rule, separator) => optional(seq(rule, repeat(seq(separator, rule)), optional(separator)));

const some = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

const OPERATORS = [
  [prec.right, 2, [":="]],
  [prec.right, 3, ["@", "::"]],
  [prec.left, 4, ["o", "^"]],
  [prec.left, 5, ["==", "!=", "==.", "!=."]],
  [prec.left, 6, ["<", "<=", ">", ">=", "<.", "<=.", ">.", ">=."]],
  [prec.left, 7, ["+", "-", "+.", "-."]],
  [prec.left, 9, ["*", "*.", "/", "/.", "div", "mod"]],
  [prec.left, 10, ["shl", "shr"]],
  [prec.left, 11, ["andb"]],
  [prec.left, 12, ["xorb"]],
  [prec.left, 13, ["orb"]],
];

const APPLICATION = 20;

module.exports = grammar({
  name: "bovex",

  externals: $ => [$.comment, $.layout_comment, $.text, $._string_text, $._recovering],

  extras: $ => [/\s/, $.comment],

  word: $ => $.identifier,

  supertypes: $ => [$._declaration, $._expression, $._pattern, $._type],

  conflicts: $ => [],

  rules: {
    source_file: $ => seq(repeat($._declaration), optional($._expression)),

    // Declarations

    _declaration: $ =>
      choice(
        $.import_declaration,
        $.open_declaration,
        $.do_declaration,
        $.value_declaration,
        $.function_declaration,
        $.type_declaration,
        $.datatype_declaration,
        $.object_declaration,
        $.local_declaration,
      ),

    import_declaration: $ => seq("import", field("path", $.string)),

    open_declaration: $ => prec.right(seq("open", $._expression)),

    do_declaration: $ => prec.right(seq("do", $._expression)),

    value_declaration: $ => prec.right(seq("val", field("pattern", $._pattern), "=", field("value", $._expression))),

    function_declaration: $ => prec.right(seq("fun", some($.function, "and"))),

    function: $ => prec.right(some($.function_clause, "|")),

    function_clause: $ =>
      prec.right(
        seq(
          optional("op"),
          field("name", choice($.identifier, $.operator)),
          repeat1(field("parameter", $._atomic_pattern)),
          optional($._annotation),
          "=",
          field("body", $._expression),
        ),
      ),

    type_declaration: $ => seq("type", field("name", $.type_identifier), "=", field("type", $._type)),

    datatype_declaration: $ => prec.right(seq("datatype", some($.datatype, "and"))),

    datatype: $ =>
      prec.right(
        seq(
          optional(field("parameters", $.type_parameters)),
          field("name", $.type_identifier),
          "=",
          some($.constructor, "|"),
        ),
      ),

    type_parameters: $ => seq("(", some($.type_identifier, ","), ")"),

    constructor: $ =>
      prec.right(seq(field("name", choice($.identifier, $.operator)), optional(seq("of", field("type", $._type))))),

    object_declaration: $ => seq("object", field("name", $.identifier), "of", field("fields", $.record_type)),

    local_declaration: $ => seq("local", repeat($._declaration), "in", repeat($._declaration), "end"),

    _annotation: $ => seq(":", field("type", $._type)),

    // Types

    _type: $ => choice($.type_identifier, $.record_type, $.parenthesized_type, $.type_application, $.tuple_type, $.function_type),

    type_identifier: $ => $.identifier,

    record_type: $ => seq("{", list($.field_type, ","), "}"),

    field_type: $ => seq(field("name", $._label), ":", field("type", $._type)),

    parenthesized_type: $ => seq("(", $._type, ")"),

    type_application: $ =>
      prec.left(
        3,
        seq(field("argument", choice($._type, $.type_arguments)), field("constructor", $.type_identifier)),
      ),

    type_arguments: $ => seq("(", $._type, repeat1(seq(",", $._type)), ")"),

    tuple_type: $ => prec.left(2, seq($._type, repeat1(prec.left(2, seq("*", $._type))))),

    function_type: $ => prec.right(1, seq($._type, "->", $._type)),

    // Patterns

    _pattern: $ =>
      choice($._atomic_pattern, $.application_pattern, $.infix_pattern, $.as_pattern, $.annotated_pattern),

    _atomic_pattern: $ =>
      choice(
        $.identifier,
        $.wildcard,
        $.number,
        $.string,
        $.boolean,
        $.tuple_pattern,
        $.record_pattern,
        $.object_pattern,
      ),

    application_pattern: $ =>
      prec.right(4, seq(field("constructor", $.identifier), field("argument", choice($._atomic_pattern, $.application_pattern)))),

    infix_pattern: $ => prec.right(3, seq($._pattern, field("operator", $.operator), $._pattern)),

    as_pattern: $ => prec.right(2, seq($._pattern, "as", $._pattern)),

    annotated_pattern: $ => prec.left(1, seq($._pattern, $._annotation)),

    tuple_pattern: $ => seq("(", list($._pattern, ","), ")"),

    record_pattern: $ => seq("{", list($.field_pattern, ","), "}"),

    object_pattern: $ => seq("{", $.object_name, list($.field_pattern, ","), "}"),

    field_pattern: $ => seq(field("name", $._label), optional(choice($._annotation, seq("=", field("value", $._pattern))))),

    wildcard: _ => "_",

    // Expressions

    _expression: $ =>
      choice(
        $._atom,
        $.application,
        $.infix_expression,
        $.annotated_expression,
        $.if_expression,
        $.case_expression,
        $.fn_expression,
        $.fail_expression,
        $.with_expression,
        $.without_expression,
      ),

    _atom: $ =>
      choice(
        $.identifier,
        alias($.prefix_operator, $.operator),
        $.quoted_operator,
        $.number,
        $.string,
        $.boolean,
        $.unit,
        $.parenthesized_expression,
        $.tuple,
        $.record,
        $.object,
        $.layout,
        $.let_expression,
        $.projection,
      ),

    // `!cell`
    prefix_operator: _ => choice("!", "~"),

    quoted_operator: $ => seq("op", choice($.operator, $.identifier)),

    unit: _ => seq("(", ")"),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    tuple: $ => seq("(", $._expression, repeat1(seq(",", $._expression)), ")"),

    record: $ => seq("{", list($.field, ","), "}"),

    object: $ => seq("{", $.object_name, list($.field, ","), "}"),

    // `{(Website) url = "a"}`, and `{() a = 1}` for one of no name
    object_name: $ => seq("(", optional($.type_identifier), ")"),

    field: $ => seq(field("name", $._label), "=", field("value", $._expression)),

    _label: $ => choice($.identifier, $.number),

    // `#1/3` of a tuple, `#name/user` of a record and `#name(User)` of an object
    projection: $ =>
      seq(
        "#",
        field("field", $._label),
        choice(
          seq("/", field("type", choice($.type_identifier, $.number, $.record_type, $.parenthesized_type))),
          seq("(", field("object", $.type_identifier), ")"),
        ),
      ),

    let_expression: $ =>
      seq("let", repeat($._declaration), "in", some($._expression, ";"), optional(";"), "end"),

    application: $ => prec.left(APPLICATION, seq(field("function", $._expression), field("argument", $._atom))),

    infix_expression: $ =>
      choice(
        prec.right(1, seq($._expression, field("operator", choice("orelse", "otherwise")), $._expression)),
        prec.right(1, seq($._expression, field("operator", choice("andalso", "andthen")), $._expression)),
        ...OPERATORS.map(([associate, precedence, names]) =>
          associate(
            precedence,
            seq(
              $._expression,
              field("operator", alias(choice(...names), $.operator)),
              $._expression,
            ),
          ),
        ),
        prec.left(4, seq($._expression, field("operator", alias($._symbol, $.operator)), $._expression)),
      ),

    annotated_expression: $ => prec.left(1, seq($._expression, $._annotation)),

    if_expression: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $._expression),
          "then",
          field("consequence", $._expression),
          "else",
          field("alternative", $._expression),
        ),
      ),

    case_expression: $ =>
      prec.right(seq("case", field("subject", $._expression), "of", optional("|"), some($.match, "|"))),

    match: $ => prec.right(seq(field("pattern", $._pattern), "=>", field("value", $._expression))),

    fn_expression: $ => prec.right(seq("fn", optional(seq("as", field("name", $.identifier))), some($.match, "|"))),

    fail_expression: $ => prec.right(2, seq("fail", $._expression)),

    // object with (Website) url = "a"
    with_expression: $ =>
      prec.left(
        seq(
          $._expression,
          "with",
          optional($.object_name),
          field("name", $.identifier),
          "=",
          field("value", $._expression),
        ),
      ),

    without_expression: $ =>
      prec.left(seq($._expression, "without", optional($.object_name), field("name", $.identifier))),

    // Text. What is in brackets inside of it is code: a value, or declarations for the rest.
    layout: $ => seq("[", repeat(choice($.text, $.layout_comment, $.embedding)), "]"),

    embedding: $ => seq("[", choice($._expression, repeat1($._declaration)), "]"),

    // Tokens

    operator: $ =>
      choice(...new Set(OPERATORS.flatMap(([, , names]) => names)), "!", "~", $._symbol),

    _symbol: _ => /[-~`!@#$%^&*=_+|:<>?\/][-~`!@#$%^&*=_+|:<>?\/.]*/,

    identifier: _ => /[A-Za-z][-'_A-Za-z0-9]*/,

    boolean: _ => choice("true", "false"),

    number: _ =>
      token(
        prec(
          1,
          choice(
            /0[xX][0-9A-Fa-f.]+/,
            /0[bB][01.]+/,
            /0[oO][0-7.]+/,
            /0[dD][0-9.]+/,
            /0[uU][0-9A-Fa-f.]+/,
            /0'[^']+'/,
            /-?[0-9]+/,
            /[-+]?[0-9]*\.[0-9]+([eE][-+]?[0-9]+)?/,
            /[-+]?[0-9]+\.[0-9]*([eE][-+]?[0-9]+)?/,
            /[-+]?[0-9]+[eE][-+]?[0-9]+/,
          ),
        ),
      ),

    string: $ => seq('"', repeat(choice($.escape_sequence, $._string_text)), token.immediate('"')),

    escape_sequence: _ => token.immediate(prec(1, /\\./)),
  },
});
