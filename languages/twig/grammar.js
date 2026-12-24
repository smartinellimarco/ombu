// inherits: _jinja

module.exports = grammar({
  name: "twig",
  externals: jinja_externals,
  extras: $ => [/\s/, $.line_comment],
  conflicts: jinja_conflicts,
  word: $ => $.identifier,
  rules: jinja({ bodies: { trans: "no string" } }),
});
