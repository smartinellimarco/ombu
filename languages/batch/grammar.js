module.exports = grammar(upstream, {
  name: "batch",

  rules: {
    // The last line can end with the file
    program: $ => seq(repeat(seq(optional($._stmt), /\r?\n/)), optional($._stmt)),
  },
});
