module.exports = grammar(upstream, {
  name: "qmldir",

  rules: {
    comment: _ => /#[^\n]*/,
  },
});
