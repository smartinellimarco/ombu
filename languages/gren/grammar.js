module.exports = grammar(upstream, {
  name: "gren",

  rules: {
    // `\{} -> a`
    record_pattern: ($, original) => choice(original, seq("{", "}")),
  },
});
