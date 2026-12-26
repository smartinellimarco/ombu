module.exports = grammar(upstream, {
  name: "scala",

  rules: {
    // A parameter of Scala 2 can be called `using`
    arguments: ($, original) =>
      choice(original, seq("(", alias($._using_argument, $.assignment_expression), optional(seq(",", $._argument_list)), ")")),

    _using_argument: $ =>
      seq(field("left", alias("using", $.identifier)), "=", field("right", $.expression)),
  },
});
