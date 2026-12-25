// inherits: _c
// https://bricxcc.sourceforge.net/nqc/doc/NQC_Guide.pdf

module.exports = with_last(grammar(with_macros(upstream), {
  name: "nqc",

  rules: {
    _top_level_item: ($, original) => choice(original, $.task_definition, $.subroutine_definition),

    task_definition: $ =>
      seq("task", field("name", $.identifier), field("parameters", $.parameter_list), field("body", $.compound_statement)),
    subroutine_definition: $ =>
      seq("sub", field("name", $.identifier), field("parameters", $.parameter_list), field("body", $.compound_statement)),

    // `void turn(const int &speed)`
    _declarator: ($, original) => choice(original, $.reference_declarator),
    reference_declarator: $ => seq("&", $.identifier),

    _non_case_statement: ($, original) =>
      choice(
        original,
        $.acquire_statement,
        $.monitor_statement,
        $.repeat_statement,
        $.start_statement,
        $.stop_statement,
        $.until_statement,
      ),

    repeat_statement: $ =>
      seq("repeat", field("count", $.parenthesized_expression), field("body", $.statement)),
    until_statement: $ => seq("until", field("condition", $.parenthesized_expression), field("body", $.statement)),

    acquire_statement: $ =>
      prec.right(seq("acquire", field("item", $._items), field("body", $.statement), optional($.catch_clause))),
    monitor_statement: $ =>
      prec.right(seq("monitor", field("item", $._items), field("body", $.statement), repeat($.catch_clause))),
    catch_clause: $ => seq("catch", optional(field("event", $._items)), field("body", $.compound_statement)),
    _items: $ => alias($.items, $.parenthesized_expression),
    items: $ => seq("(", choice($.expression, $.comma_expression), ")"),

    start_statement: $ => seq("start", field("task", $.identifier), ";"),
    stop_statement: $ => seq("stop", field("task", $.identifier), ";"),
  },
}));
