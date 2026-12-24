module.exports = grammar(upstream, {
  name: "jsonnet",

  rules: {
    // A file can have only comments
    document: ($, original) => optional(original),
  },
});
