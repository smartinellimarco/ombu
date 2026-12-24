// The modifiers go in any order, `ref` among them, as in `private ref static Foo foo;`
const WORDS = ["autoptr", "const", "external", "local", "native", "notnull", "owned", "private", "protected", "proto", "ref", "static"];

// The `;` that a line can go without
const with_end = ($, rule) => {
  if (rule.value === ";") {
    return choice(rule, $._line_end);
  }

  const { content, members } = rule;

  return {
    ...rule,
    ...(content && { content: with_end($, content) }),
    ...(members && { members: members.map(it => with_end($, it)) }),
  };
};

const ENDED = [
  "assignment", "break", "continue", "decl_field", "decl_variable", "delete", "return",
  "statement_expression", "typedef",
];

module.exports = grammar(upstream, {
  name: "enforce",

  externals: $ => [$._line_end, $._item, $._else_of_rest, $._else, $._rest, $._recovering],

  extras: ($, original) => original.concat([$.preproc_rest]),

  conflicts: ($, original) =>
    original
      .filter(names => !names.some(name => name.name === "method_modifier"))
      .concat([[$.method_modifier, $.field_modifier], [$.method_modifier, $.variable_modifier], [$.method_modifier, $.class_modifier]]),

  rules: {
    ...Object.fromEntries(ENDED.map(name => [name, with_end])),

    // The `;` after a body is of what has it
    decl_class: ($, original) => prec.right(original),

    decl_enum: ($, original) => prec.right(original),

    decl_method: ($, original) => prec.right(with_end($, original)),

    // `_item` is never there: it tells the scanner where something can start
    compilation_unit: $ =>
      repeat(choice($.decl_class, $.decl_enum, $.decl_method, $.decl_variable, $.typedef, $._item, ";")),

    class_body: $ => seq("{", repeat(choice($.decl_enum, $.decl_field, $.decl_method, $._item, ";")), "}"),

    statement: ($, original) => choice(...original.members.filter(it => it.name !== "invokation"), $._item),

    // The line can end after `{ }`, since it could be an array, and it isn't one
    block: ($, original) => prec.right(seq(original, optional($._line_end))),

    array_creation: ($, original) => prec.dynamic(-1, original),

    enum_body: $ => seq("{", repeat(seq(choice($.enum_member, $._item), optional(choice(",", ";")))), "}"),

    // The second branch of what cuts an item in two:
    //
    //   #ifdef A
    //   class Foo : Bar
    //   #else
    //   class Foo : Baz
    //   #endif
    //   {
    preproc_rest: $ => seq($._else_of_rest, alias($._else, $.preproc_else), alias($._rest, $.preproc_code)),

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
