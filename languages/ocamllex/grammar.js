module.exports = grammar(upstream, {
  name: "ocamllex",

  rules: {
    // `'''` is a quote too.
    character: $ => seq("'", choice(/[^\\']/, "'", $._null, $.escape_sequence), "'"),
  },
});
