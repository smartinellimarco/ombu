// inherits: _jinja

module.exports = grammar({
  name: "nunjucks",
  externals: jinja_externals,
  conflicts: jinja_conflicts,
  word: $ => $.identifier,
  rules: jinja({ front_matter: true }),
});
