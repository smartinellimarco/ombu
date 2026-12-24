const list = rule => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

module.exports = grammar(upstream, {
  name: "kcl",

  rules: {
    array_expr: $ => seq("[", list($._expr), "]"),
    _call_arguments: $ => seq("(", list(choice(field("unlabeledArg", $._expr), $.labeledArg)), ")"),
  },
});
