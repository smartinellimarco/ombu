const separated = rule => optional(seq(rule, repeat(seq(",", rule))));

module.exports = grammar(upstream, {
  name: "tiger",

  rules: {
    // \^C a control, \065 in decimal, and the blank between two `\` that is skipped
    escape_sequence: ($, original) =>
      choice(original, token.immediate(/\\(\^[@-_?]|[0-9]{3}|[ \t\r\n]+\\)/)),

    // Appel's chapter 15: functions are values
    function_type: $ =>
      prec.right(
        seq(
          field("parameters", choice($._type_identifier, seq("(", separated($._function_part), ")"))),
          "->",
          field("return_type", $._function_part),
        ),
      ),

    _function_part: $ => choice($.type_alias, $.function_type),

    _type: ($, original) => choice(original, $.function_type),

    function_call: $ =>
      seq(
        field("function", choice($.identifier, $.function_call)),
        "(",
        field("arguments", separated($._expr)),
        ")",
      ),
  },
});
