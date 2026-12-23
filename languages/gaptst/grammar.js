module.exports = grammar(upstream, {
  name: "gaptst",

  rules: {
    if_statement: $ =>
      seq(
        "#@if",
        field("condition", $.gap_expression),
        repeat(choice($.comment, $.test_case)),
        repeat($.elif_clause),
        optional($.else_clause),
        "#@fi",
        "\n",
      ),

    elif_clause: $ =>
      seq("#@elif", field("condition", $.gap_expression), repeat(choice($.comment, $.test_case))),

    // `#@local S, T`, the names of the file
    local_statement: $ =>
      seq(
        "#@local",
        optional(seq(/[ \t]+/, $.identifier, repeat(seq(/[ \t]*,[ \t]*/, $.identifier)))),
        /[ \t]*[,;]?[ \t]*\r?\n/,
      ),

    identifier: _ => /[A-Za-z0-9_@]+/,
  },
});
