// inherits: _jinja

module.exports = grammar({
  name: "tera",
  externals: jinja_externals,
  conflicts: jinja_conflicts,
  word: $ => $.identifier,
  rules: jinja({ bodies: { component: false }, components: true, front_matter: true }),
});
