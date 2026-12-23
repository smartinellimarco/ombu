module.exports = grammar(upstream, {
  name: "gap",

  rules: {
    // The last expression needs no `;`: the condition of a test, `#@if IsBound(x)`, is just that.
    source_file: ($, original) => seq(original, optional($._expression)),
  },
});
