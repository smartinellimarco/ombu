// https://vector.dev/docs/reference/vrl/expressions/#path

module.exports = grammar(upstream, {
  name: "vrl",

  rules: {
    // A path goes after any value, "text".length too.
    query: ($, original) =>
      choice(original, seq($._literal, alias($._path_begin_with_dot, $.path))),
  },
});
