module.exports = grammar(upstream, {
  name: "gstlaunch",

  rules: {
    string_literal: $ =>
      choice(
        seq('"', repeat(choice($.escape_sequence, alias(token.immediate(prec(1, /[^"\\]+/)), $.string_content))), '"'),
        seq("'", repeat(choice($.escape_sequence, alias(token.immediate(prec(1, /[^'\\]+/)), $.string_content))), "'"),
      ),

    value: $ => choice(token.immediate(/[^\s"';!,][^\s";!,]*/), $.string_literal),

    escape_sequence: _ => token.immediate(/\\(.|\r?\n)/),

    // `mux. ! filesink` takes any pad.
    reference: $ =>
      prec.right(
        seq(
          field("element", optional($.identifier)),
          ".",
          optional(seq(field("pad", $.identifier), repeat(seq(",", field("pad", $.identifier))))),
        ),
      ),
  },
});
