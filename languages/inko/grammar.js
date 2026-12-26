// https://github.com/inko-lang/inko/blob/main/ast/src/parser.rs
module.exports = grammar(upstream, {
  name: "inko",

  rules: {
    // io.Error
    scoped_type: $ => seq(field("module", $.identifier), ".", field("name", alias($.constant, $.type))),
    _type: ($, original) => choice(original, prec.right($.scoped_type), $.integer),
    generic_type: $ => seq(field("name", choice($.constant, $.scoped_type)), field("arguments", $.type_arguments)),
    _type_parameter_requirement: ($, original) => choice(original, $.scoped_type),
    _required_trait: ($, original) => choice(original, $.scoped_type),
    implement_trait: $ =>
      seq(
        "impl",
        field("trait", choice($.generic_type, $.scoped_type, alias($.constant, $.type))),
        "for",
        field("class", $.constant),
        field("bounds", optional($.bounds)),
        field("body", $.implement_trait_body),
      ),
    enum_pattern: $ =>
      seq(
        field("name", choice($.constant, $.scoped_type)),
        field("arguments", alias($.enum_pattern_arguments, $.arguments)),
      ),

    _class_modifier: ($, original) => choice(original, seq("extern", "(", $.identifier, ")")),
  },
});
