// inherits: _jinja

module.exports = grammar({
  name: "htmldjango",
  externals: jinja_externals,
  conflicts: jinja_conflicts,
  word: $ => $.identifier,
  rules: {
    ...jinja({
      // {% component a %} is of Laces, and {% component "a" %}, of django-components
      bodies: { trans: false, component: "string" },
      filter_argument: $ =>
        choice(
          $.identifier,
          $._number,
          $.string,
          $.member,
          alias($._negative, $.unary_expression),
          alias($._translated, $.call),
        ),
    }),

    _negative: $ => prec(1, seq(field("operator", "-"), field("operand", $._number))),

    // a|default:_("b")
    _translated: $ => seq(field("function", alias("_", $.identifier)), $.arguments),
  },
});
