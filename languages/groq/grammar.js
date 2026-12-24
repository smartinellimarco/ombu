// https://spec.groq.dev

const PREC = {
  arrow: 1,
  or: 2,
  and: 3,
  comparison: 4,
  range: 5,
  sum: 6,
  product: 7,
  negative: 8,
  power: 9,
  prefix: 10,
  traversal: 11,
};

const list = (rule) => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

module.exports = grammar({
  name: "groq",

  extras: $ => [/[\s\u0085\u00a0]/, $.comment],

  word: $ => $.identifier,

  rules: {
    source_file: $ => seq(repeat($.function_definition), optional($._expression)),

    // fn film::short($film) = $film{title, year};
    function_definition: $ =>
      seq(
        "fn",
        field("name", $.scoped_identifier),
        field("parameters", $.parameters),
        "=",
        field("body", $._expression),
        ";",
      ),

    parameters: $ => seq("(", list($.parameter), ")"),

    _expression: $ =>
      choice(
        $.star,
        $.this,
        $.parent,
        $.identifier,
        $.parameter,
        $.string,
        $.number,
        $.true,
        $.false,
        $.null,
        $.array,
        $.object,
        $.parenthesized_expression,
        $.function_call,
        $.pipe_expression,
        $.attribute_access,
        $.dereference,
        $.subscript,
        $.projection,
        $.unary_expression,
        $.binary_expression,
        $.pair,
      ),

    star: _ => "*",

    this: _ => "@",

    // ^.^ is the parent of the parent.
    parent: _ => token(seq("^", repeat(".^"))),

    identifier: _ => /[a-zA-Z_][a-zA-Z0-9_]*/,

    scoped_identifier: $ =>
      seq(field("namespace", $.identifier), "::", field("name", $.identifier)),

    parameter: _ => /\$[a-zA-Z0-9_]+/,

    string: $ =>
      choice(
        seq('"', repeat(choice(token.immediate(prec(1, /[^"\\]+/)), $.escape_sequence)), '"'),
        seq("'", repeat(choice(token.immediate(prec(1, /[^'\\]+/)), $.escape_sequence)), "'"),
      ),

    escape_sequence: _ => token.immediate(/\\(u[0-9a-fA-F]{4}|u\{[0-9a-fA-F]+\}|[^u])/),

    number: _ => /\d+(\.\d+)?([eE][+-]?\d+)?/,

    true: _ => "true",

    false: _ => "false",

    null: _ => "null",

    array: $ => seq("[", list(choice($._expression, $.spread)), "]"),

    // A `{` after a value is a projection of it.
    object: $ => $._attributes,

    _attributes: $ => seq("{", list(choice($._expression, $.attribute, $.spread)), "}"),

    // "name": value
    attribute: $ => seq(field("name", choice($.string, $.parameter)), ":", field("value", $._expression)),

    spread: $ => seq("...", optional($._expression)),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    function_call: $ =>
      seq(field("function", choice($.identifier, $.scoped_identifier)), field("arguments", $.arguments)),

    arguments: $ => seq("(", list(choice($._expression, $.ordering, $.tuple)), ")"),

    // order(year desc)
    ordering: $ => seq($._expression, choice("asc", "desc")),

    pipe_expression: $ => prec.left(PREC.traversal, seq($._expression, "|", $.function_call)),

    attribute_access: $ =>
      prec.left(
        PREC.traversal,
        seq($._expression, ".", field("name", choice($.identifier, $.parenthesized_expression, $.tuple))),
      ),

    // person.(name, age), of a selector.
    tuple: $ => seq("(", $._selected, repeat1(seq(",", $._selected)), ")"),
    _selected: $ => choice($._expression, $.tuple),

    dereference: $ =>
      prec.left(PREC.traversal, seq($._expression, "->", optional(field("name", $.identifier)))),

    subscript: $ => prec.left(PREC.traversal, seq($._expression, optional("."), "[", optional($._expression), "]")),

    projection: $ => prec.left(PREC.traversal, seq($._expression, optional("|"), $._attributes)),

    unary_expression: $ =>
      choice(
        prec(PREC.prefix, seq(choice("!", "+"), $._expression)),
        prec(PREC.negative, seq("-", $._expression)),
      ),

    binary_expression: $ =>
      choice(
        prec.right(PREC.power, seq($._expression, "**", $._expression)),
        prec.left(PREC.product, seq($._expression, choice("*", "/", "%"), $._expression)),
        prec.left(PREC.sum, seq($._expression, choice("+", "-"), $._expression)),
        prec.left(PREC.range, seq($._expression, choice("..", "..."), $._expression)),
        prec.left(
          PREC.comparison,
          seq($._expression, choice("==", "!=", "<", "<=", ">", ">=", "in", "match"), $._expression),
        ),
        prec.left(PREC.and, seq($._expression, "&&", $._expression)),
        prec.left(PREC.or, seq($._expression, "||", $._expression)),
      ),

    // condition => value
    pair: $ =>
      prec.right(PREC.arrow, seq(field("condition", $._expression), "=>", field("value", $._expression))),

    comment: _ => token(seq("//", /[^\n]*/)),
  },
});
