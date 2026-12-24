module.exports = grammar(upstream, {
  name: "java",

  rules: {
    // What a page puts in is an expression alone, `<%= a.b() %>`
    program: ($, original) => choice(original, $.expression),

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
