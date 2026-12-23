// The modifiers go in any order, `ref` among them, as in `private ref static Foo foo;`
const WORDS = ["autoptr", "const", "external", "native", "notnull", "owned", "private", "protected", "proto", "ref", "static"];

module.exports = grammar(upstream, {
  name: "enforce",

  conflicts: ($, original) =>
    original
      .filter(names => !names.some(name => name.name === "method_modifier"))
      .concat([[$.method_modifier, $.field_modifier], [$.method_modifier, $.variable_modifier], [$.method_modifier, $.class_modifier]]),

  rules: {
    method_modifier: _ => choice(...WORDS, "event", "override", "sealed", "volatile"),

    field_modifier: _ => choice(...WORDS, "reference"),

    variable_modifier: _ => choice(...WORDS, "reference"),

    formal_parameter_modifier: _ => choice(...WORDS, "inout", "out"),

    // Only inside of another type: array<ref Foo>
    type_ref: $ => prec(2, seq(choice("autoptr", "ref"), $.type)),

    // The cases can be in any order, and there can be none
    switch_body: $ => seq("{", repeat(choice($.switch_case, $.switch_default, $.statement)), "}"),

    switch_case: $ => prec.right(seq("case", field("label", $._expression), ":", repeat($.statement))),

    switch_default: $ => prec.right(seq("default", ":", repeat($.statement))),

    // #ifdef SERVER // on the server
    preproc_const: _ => token.immediate(choice(/[^\s"#\/]+/, /"[^\n"]*"/)),
  },
});
