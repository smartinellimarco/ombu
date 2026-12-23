module.exports = grammar(upstream, {
  name: "php_only",

  conflicts: ($, original) => original.concat([]),

  rules: {
    // The code of a template is often only an expression, or the arguments of a call
    program: $ =>
      seq(
        optional($.php_tag),
        repeat($.statement),
        optional(seq($.expression, repeat(seq(",", $.expression)), optional(","))),
        optional($.php_end_tag),
      ),
  },
});
