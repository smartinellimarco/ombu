// https://github.com/p-org/P/blob/master/Src/PCompiler/CompilerCore/Parser/PParser.g4
module.exports = grammar(upstream, {
  name: "p",

  rules: {
    // scenario A observes b { … }
    spec_machine_decl: $ =>
      seq(
        choice("scenario", "spec"),
        field("name", $.identifier),
        "observes",
        $.event_set_literal,
        $.machine_body,
      ),

    // (a = 1), with no comma after it
    named_tuple_body: $ => {
      const field = seq($.identifier, "=", $.rvalue);

      return seq(field, repeat(seq(",", field)), optional(","));
    },
  },
});
