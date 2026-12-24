module.exports = grammar(upstream, {
  name: "systemverilog",

  rules: {
    // Yosys: `module a (...);`, with its ports in the body
    list_of_ports: ($, original) => choice(original, seq("(", "...", ")")),

    specify_item: ($, original) => choice(original, $._directives),

    // Yosys: `$_DFF_N_ a (.C(b));`, the name of one of its cells
    module_identifier: ($, original) => choice(original, alias($._cell_name, $.simple_identifier)),

    _cell_name: _ => token(prec(1, /\$_[A-Za-z0-9_$]+/)),

    // `0:1:2`
    timing_check_limit: ($, original) =>
      seq(original, optional(seq(":", $.expression, ":", $.expression))),

    // `.a(b), `PORTS`, `.a(b), )` and ``PORTS `MORE_PORTS`
    list_of_port_connections: ($, original) =>
      choice(
        original,
        seq(commas($.named_port_connection), ",", repeat($._directives)),
        repeat1($._directives),
      ),

    list_of_parameter_value_assignments: ($, original) =>
      choice(
        original,
        seq(commas($.named_parameter_assignment), ",", repeat($._directives)),
        repeat1($._directives),
      ),

    // `input a `ASSIGNMENT(1),`
    list_of_port_declarations: $ =>
      seq(
        "(",
        optional(
          commas(
            seq(
              optional($.conditional_compilation_directive),
              repeat($.attribute_instance),
              $.ansi_port_declaration,
              optional($.text_macro_usage),
            ),
          ),
        ),
        ")",
      ),

    // `PORTS([1:0])` and `ASSERT(a, b |-> c)`
    actual_argument: ($, original) =>
      choice(
        original,
        seq("[", $._constant_range_expression, "]"),
        seq($.param_expression, choice("|->", "|=>"), $.property_expr),
      ),
  },
});

function commas(rule) {
  return seq(rule, repeat(seq(",", rule)));
}
