module.exports = grammar(upstream, {
  name: "java",

  rules: {
    // What goes before `super(a);` can be code that doesn't use `this`
    // https://openjdk.org/jeps/513
    constructor_body: $ =>
      seq("{", repeat($.statement), optional(seq($.explicit_constructor_invocation, repeat($.statement))), "}"),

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
