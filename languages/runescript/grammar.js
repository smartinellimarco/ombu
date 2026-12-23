const separated = rule => seq(rule, repeat(seq(",", rule)));

module.exports = grammar(upstream, {
  name: "runescript",

  rules: {
    // [command,queue*](queue $queue, int $delay)
    script: $ =>
      seq(
        "[",
        field("trigger", $.identifier),
        ",",
        field("subject", $.identifier),
        optional("*"),
        "]",
        optional(seq($.parameter_list, optional($.type_list))),
        repeat($._statement),
      ),

    parameter_list: $ => seq("(", optional(separated($.parameter)), ")"),

    type_list: $ => prec(10, seq("(", optional(separated($.type)), ")")),

    if_statement: $ =>
      prec.right(seq("if", $.parenthesized_condition, $._statement, optional(seq("else", $._statement)))),

    while_statement: $ => seq("while", $.parenthesized_condition, $._statement),

    parenthesized_condition: $ => seq("(", $.condition, ")"),

    expression_statement: $ => seq(choice($._expression, alias($._queue_call, $.call)), ";"),

    // queue*(script, 0)(npc_uid): the second ones are for the script
    _queue_call: $ =>
      seq(
        field("callee", $.identifier),
        "*",
        "(",
        optional($.expression_list),
        ")",
        "(",
        optional($.expression_list),
        ")",
      ),
  },
});
