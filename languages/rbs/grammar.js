module.exports = grammar(upstream, {
  name: "rbs",

  rules: {
    // `#| | (Integer) -> nil` is one more overload
    inline_prefix: _ => token(choice(/#:\s*/, /#\s*@rbs\s*/, /#\s*\|(\s*\|)?\s*/)),
  },
});
