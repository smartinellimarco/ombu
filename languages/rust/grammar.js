module.exports = grammar(upstream, {
  name: "rust",

  rules: {
    // The last expression needs no `;`, as the one of a block: a piece of code can be just that.
    source_file: $ => seq(optional($.shebang), repeat($._statement), optional($._expression)),
  },
});
