// inherits: _jinja

module.exports = grammar({
  name: "jinja",
  externals: jinja_externals,
  conflicts: jinja_conflicts,
  word: $ => $.identifier,
  rules: jinja(),
});
