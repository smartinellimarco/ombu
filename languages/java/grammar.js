module.exports = grammar(upstream, {
  name: "java",

  rules: {
    // Object @Nullable ... args
    spread_parameter: $ =>
      seq(
        optional($.modifiers),
        $._unannotated_type,
        repeat($._annotation),
        "...",
        $.variable_declarator,
      ),
  },
});
