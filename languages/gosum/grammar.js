module.exports = grammar(upstream, {
  name: "gosum",

  rules: {
    module_path: _ => /[a-zA-Z0-9\-_.\/~!+]+/,
  },
});
