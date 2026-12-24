// https://docs.gap-system.org/doc/ref/chap7.html#X87712F9D8732193C
module.exports = grammar(upstream, {
  name: "gaptst",

  // Every line says what it is with how it starts
  extras: _ => [],

  rules: {
    test_file: $ => repeat(choice($._item, $.local_statement, $.exec_statement, $.if_statement)),

    _item: $ => choice($.comment, $.test_case, $._blank),

    if_statement: $ =>
      seq(
        "#@if",
        field("condition", $.gap_expression),
        repeat($._item),
        repeat($.elif_clause),
        optional($.else_clause),
        "#@fi",
      ),

    elif_clause: $ => seq("#@elif", field("condition", $.gap_expression), repeat($._item)),

    else_clause: $ => seq("#@else", $._blank, repeat($._item)),

    exec_statement: $ => seq("#@exec", $.gap_expression),

    // `#@local S, T`, the names of the file
    local_statement: $ =>
      seq(
        "#@local",
        optional(seq(/[ \t]+/, $.identifier, repeat(seq(/[ \t]*,[ \t]*/, $.identifier)))),
        /[ \t]*[,;]?[ \t]*\r?\n/,
      ),

    test_case: $ =>
      prec.right(
        seq(
          "gap> ",
          alias($.gap_expression, $.input_line),
          repeat(choice(seq("> ", alias($.gap_expression, $.input_line)), $.output_line)),
        ),
      ),

    comment: _ => /#([^@\r\n][^\n]*)?\n?/,

    gap_expression: _ => token.immediate(prec(-1, /[^\n]*\n|[^\n]+/)),

    identifier: _ => /[A-Za-z0-9_@]+/,

    _blank: _ => /[ \t\r]*\n/,
  },
});
