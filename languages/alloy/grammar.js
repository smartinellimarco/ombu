// https://grafana.com/docs/alloy/latest/get-started/configuration-syntax/

const PREC = { or: 1, and: 2, compare: 3, add: 4, multiply: 5, power: 6, unary: 7, postfix: 8 };

const list = rule => seq(repeat(seq(rule, ",")), optional(rule));

module.exports = grammar({
  name: "alloy",

  extras: $ => [/\s/, $.comment],

  word: $ => $.identifier,

  supertypes: $ => [$._expression],

  rules: {
    source_file: $ => repeat($._statement),

    _statement: $ => choice($.attribute, $.block),

    attribute: $ => seq(field("name", $.identifier), "=", field("value", $._expression)),

    // prometheus.scrape "default" { … }
    block: $ => seq(field("name", $.block_name), optional(field("label", $.string)), "{", repeat($._statement), "}"),

    block_name: $ => seq($.identifier, repeat(seq(".", $.identifier))),

    _expression: $ =>
      choice(
        $.array,
        $.binary_expression,
        $.boolean,
        $.call_expression,
        $.field_expression,
        $.float,
        $.identifier,
        $.integer,
        $.null,
        $.object,
        $.parenthesized_expression,
        $.raw_string,
        $.string,
        $.subscript_expression,
        $.unary_expression,
      ),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    field_expression: $ => prec(PREC.postfix, seq(field("value", $._expression), ".", field("name", $.identifier))),

    subscript_expression: $ =>
      prec(PREC.postfix, seq(field("value", $._expression), "[", field("index", $._expression), "]")),

    call_expression: $ => prec(PREC.postfix, seq(field("function", $._expression), field("arguments", $.arguments))),

    arguments: $ => seq("(", list($._expression), ")"),

    unary_expression: $ => prec(PREC.unary, seq(field("operator", choice("!", "-")), $._expression)),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.or, "||"],
          [PREC.and, "&&"],
          [PREC.compare, choice("!=", "<", "<=", "==", ">", ">=")],
          [PREC.add, choice("+", "-")],
          [PREC.multiply, choice("%", "*", "/")],
        ].map(([level, operator]) =>
          prec.left(level, seq(field("left", $._expression), field("operator", operator), field("right", $._expression))),
        ),
        prec.right(PREC.power, seq(field("left", $._expression), field("operator", "^"), field("right", $._expression))),
      ),

    array: $ => seq("[", list($._expression), "]"),

    object: $ => seq("{", list($.entry), "}"),

    entry: $ => seq(field("name", choice($.identifier, $.raw_string, $.string)), "=", field("value", $._expression)),

    string: $ =>
      seq('"', repeat(choice(token.immediate(prec(1, /[^"\\\n]+/)), $.escape_sequence)), token.immediate('"')),

    escape_sequence: _ =>
      token.immediate(/\\(x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|[0-7]{3}|[^xuU0-7\n])/),

    raw_string: _ => /`[^`]*`/,

    integer: _ => /[0-9]+/,

    float: _ => /[0-9]+\.[0-9]*([eE][-+]?[0-9]+)?|\.[0-9]+([eE][-+]?[0-9]+)?|[0-9]+[eE][-+]?[0-9]+/,

    boolean: _ => choice("false", "true"),

    null: _ => "null",

    identifier: _ => /[a-zA-Z_][a-zA-Z0-9_]*/,

    comment: _ => token(choice(/\/\/[^\n]*/, /\/\*[^*]*\*+([^\/*][^*]*\*+)*\//)),
  },
});
