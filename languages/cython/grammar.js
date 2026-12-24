// https://cython.readthedocs.io/en/latest/src/reference/language_basics.html

const comma_sep1 = rule => seq(rule, repeat(seq(",", rule)));

module.exports = grammar(upstream, {
  name: "cython",

  supertypes: ($, original) => original.concat([$.expression_statement]),

  rules: {
    // As in the grammar of Python, whose queries these ones go on from
    expression_statement: $ =>
      choice($.expression, $.tuple_expression, $.assignment, $.augmented_assignment, $.yield),
    tuple_expression: $ => seq($.expression, ",", optional(seq(comma_sep1($.expression), optional(",")))),
  },
});
