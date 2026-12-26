// https://github.com/iden3/circom/blob/master/parser/src/lang.lalrpop

const many = rule => seq(rule, repeat(seq(",", rule)));

module.exports = grammar(upstream, {
  name: "circom",

  rules: {
    _definition: ($, original) => choice(original, $.bus_definition),
    template_definition: $ =>
      seq(
        "template",
        repeat(field("type", $.template_type)),
        field("name", $.identifier),
        optional($.parameter_list),
        field("body", $.template_body),
      ),
    template_type: ($, original) => choice(original, $.extern_c),
    extern_c: _ => "extern_c",
    bus_definition: $ =>
      seq(
        "bus",
        field("name", $.identifier),
        optional($.parameter_list),
        field("body", $.template_body),
      ),
    main_component_definition: $ =>
      seq(
        "component",
        "main",
        optional($.main_component_public_signals),
        "=",
        field("value", $._expression),
        $._semicolon,
      ),

    // signal input a, input signal a, and Bus input a, input Bus(2) a
    _statement: ($, original) => choice(original, $.bus_declaration_statement),
    signal_declaration_statement: $ =>
      seq(
        choice(seq("signal", optional($.signal_visibility)), seq($.signal_visibility, "signal")),
        optional($.signal_tags),
        choice(many($._signal_declaration), $._several),
        $._semicolon,
      ),
    bus_declaration_statement: $ =>
      seq(
        choice(
          seq(field("type", $._bus), optional($.signal_visibility)),
          seq($.signal_visibility, field("type", $._bus)),
        ),
        optional($.signal_tags),
        many($._signal_declaration),
        $._semicolon,
      ),
    _bus: $ => choice($.identifier, alias($._bus_of, $.call_expression)),
    _bus_of: $ => seq($.identifier, "(", optional($.argument_list), ")"),
    variable_declaration_statement: $ =>
      seq("var", choice(many($._variable_declaration), $._several), $._semicolon),
    component_declaration_statement: $ =>
      seq("component", choice(many($._variable_declaration), $._several), $._semicolon),

    // var (a, b) = c;
    _several: $ =>
      seq($.name_list, optional(seq(choice("=", "<==", "<--"), field("value", $._expression)))),
    name_list: $ => seq("(", many(seq(field("name", $.identifier), optional(field("type", $.array_type)))), ")"),

    _expression: ($, original) => choice(original, $.string, $.parallel_expression),
    parallel_expression: $ => prec.right(1, seq($.parallel, $._expression)),
    call_expression: $ =>
      prec.left(
        1,
        seq($.identifier, "(", optional($.argument_list), ")", optional($.anonymous_inputs)),
      ),

    // `_` is what isn't wanted
    identifier: _ => /[$_]*[a-zA-Z][a-zA-Z$_0-9]*|_/,
    int_literal: _ => /\d+|0x[0-9a-fA-F]*/,
  },
});
