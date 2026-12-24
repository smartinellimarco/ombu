// https://jakarta.ee/specifications/expression-language/6.0/jakarta-expression-language-spec-6.0
const PREC = {
  assignment: 1,
  lambda: 2,
  ternary: 3,
  concat: 4,
  or: 5,
  and: 6,
  equality: 7,
  relation: 8,
  sum: 9,
  product: 10,
  unary: 11,
  postfix: 12,
};

const list_of = rule => optional(seq(rule, repeat(seq(",", rule))));

module.exports = grammar({
  name: "el",

  extras: _ => [/\s/],

  word: $ => $.identifier,

  conflicts: $ => [
    [$._expression, $.parameters],
    [$._expression, $.qualified_name],
  ],

  rules: {
    program: $ => optional(seq($._expression, repeat(seq(";", $._expression)))),

    _expression: $ =>
      choice(
        $.identifier,
        $.number,
        $.string,
        $.boolean,
        $.null,
        $.member_expression,
        $.subscript_expression,
        $.call_expression,
        $.unary_expression,
        $.binary_expression,
        $.ternary_expression,
        $.assignment_expression,
        $.lambda_expression,
        $.parenthesized_expression,
        $.list,
        $.map,
      ),

    identifier: _ => /[\p{L}_$][\p{L}\p{N}_$]*/,
    number: _ => /\d+(\.\d*)?([eE][+-]?\d+)?|\.\d+([eE][+-]?\d+)?/,
    boolean: _ => choice("false", "true"),
    null: _ => "null",
    // "a", and \"a\" in an attribute of a page
    string: $ =>
      choice(
        ...[/[^"\\]+/, /[^'\\]+/].flatMap((text, i) => {
          const quote = i === 0 ? '"' : "'";
          const content = alias(token.immediate(prec(1, text)), $.string_content);

          return [
            seq(quote, repeat(choice(content, $.escape)), token.immediate(quote)),
            seq(`\\${quote}`, optional(content), token.immediate(prec(1, `\\${quote}`))),
          ];
        }),
      ),
    escape: _ => token.immediate(/\\./),

    member_expression: $ =>
      prec(
        PREC.postfix,
        seq(field("object", $._expression), ".", field("property", alias($.identifier, $.property))),
      ),
    subscript_expression: $ =>
      prec(PREC.postfix, seq(field("object", $._expression), "[", field("index", $._expression), "]")),
    call_expression: $ =>
      prec(
        PREC.postfix,
        seq(field("function", choice($._expression, $.qualified_name)), field("arguments", $.arguments)),
      ),
    // fn:length. `{a: b(c)}` is a map.
    qualified_name: $ =>
      prec.dynamic(
        -1,
        seq(field("namespace", alias($.identifier, $.namespace)), ":", field("name", $.identifier)),
      ),
    arguments: $ => seq("(", list_of($._expression), ")"),

    unary_expression: $ =>
      prec(PREC.unary, seq(field("operator", choice("!", "-", "empty", "not")), $._expression)),
    binary_expression: $ =>
      choice(
        ...[
          [PREC.concat, "+="],
          [PREC.or, "||", "or"],
          [PREC.and, "&&", "and"],
          [PREC.equality, "==", "!=", "eq", "ne"],
          [PREC.relation, "<", "<=", ">", ">=", "lt", "le", "gt", "ge", "instanceof"],
          [PREC.sum, "+", "-"],
          [PREC.product, "*", "/", "%", "div", "mod"],
        ].map(([level, ...operators]) =>
          prec.left(
            level,
            seq(
              field("left", $._expression),
              field("operator", choice(...operators)),
              field("right", $._expression),
            ),
          ),
        ),
      ),
    ternary_expression: $ =>
      prec.right(
        PREC.ternary,
        seq(
          field("condition", $._expression),
          "?",
          field("consequence", $._expression),
          ":",
          field("alternative", $._expression),
        ),
      ),
    assignment_expression: $ =>
      prec.right(
        PREC.assignment,
        seq(field("left", $._expression), "=", field("right", $._expression)),
      ),
    lambda_expression: $ =>
      prec.right(
        PREC.lambda,
        seq(
          field("parameters", choice($.identifier, $.parameters)),
          "->",
          field("body", $._expression),
        ),
      ),
    parameters: $ => seq("(", list_of($.identifier), ")"),
    parenthesized_expression: $ => seq("(", $._expression, ")"),

    list: $ => seq("[", list_of($._expression), "]"),
    // A set, {a, b}, and a map, {a: b}
    map: $ => seq("{", list_of(choice($._expression, $.pair)), "}"),
    pair: $ => seq(field("key", $._expression), ":", field("value", $._expression)),
  },
});
