// https://github.com/kos-lang/kos/blob/master/doc/grammar.md
const separated = rule => seq(rule, repeat(seq(",", rule)));

module.exports = grammar(upstream, {
  name: "kos",

  extras: $ => [$.comment, /[\s\u00A0\uFEFF]/],

  conflicts: $ => [
    // (a) is a value, and the parameters of a function when `=>` follows
    [$.parameter, $._primary_expression],
  ],

  rules: {
    parameter: $ => field("parameter", $.identifier),

    parameter_list: $ =>
      prec.left("parameters", seq("(", optional(seq(separated($._parameter_definition), optional(","))), ")")),

    // for const _ in values {}
    _for_in_expression: $ =>
      seq(
        choice(
          $.var_list,
          $.const_list,
          alias($._var_placeholder, $.var_list),
          alias($._const_placeholder, $.const_list),
          $._identifier_list,
        ),
        "in",
        $._rhs_expression,
      ),

    _var_placeholder: _ => seq("var", "_"),

    _const_placeholder: _ => seq("const", "_"),

    class_body: $ => seq("{", repeat(choice($.class_member, ";")), "}"),

    object: $ => seq("{", optional(seq($.property, repeat(seq(",", optional($.property))))), "}"),

    _string: $ => choice($.string_literal, $.raw_string_literal),

    raw_string_literal: _ => /[rR]"[^"]*"/,

    string_literal: $ =>
      seq(
        '"',
        repeat(choice($._string_text, $.escape_sequence, $.interpolation)),
        token.immediate(prec(1, '"')),
      ),

    _string_text: _ => token.immediate(prec(1, /[^"\\\r\n]+/)),

    escape_sequence: _ => token.immediate(prec(1, /\\(x[0-9a-fA-F]{2}|x\{[0-9a-fA-F]+\}|[^x(\r\n])/)),

    interpolation: $ => seq(token.immediate(prec(1, "\\(")), $._rhs_expression, ")"),
  },
});
