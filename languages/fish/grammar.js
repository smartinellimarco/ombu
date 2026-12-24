module.exports = grammar(upstream, {
  name: "fish",

  rules: {
    // The last line can end with the file, or with the string it is in
    program: ($, original) => seq(original, optional($._statement)),
  },
});
