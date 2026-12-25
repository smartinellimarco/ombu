// https://kotlinlang.org/spec/syntax-and-grammar.html

const accessor = ($, word, ...parameters) =>
  choice(
    prec.dynamic(1, seq($.modifiers, word)),
    prec.dynamic(
      1,
      seq(optional($.modifiers), word, "(", ...parameters, ")", optional(seq(":", $._type)), $.function_body),
    ),
  );

module.exports = grammar(upstream, {
  name: "kotlin",

  conflicts: ($, original) => original.concat([[$.property_declaration], [$._property_accessors]]),

  rules: {
    // In lines of their own they are of the property too
    _property_accessors: $ =>
      choice(
        seq(optional($._semi), $.getter, optional(seq(optional($._semi), $.setter))),
        seq(optional($._semi), $.setter, optional(seq(optional($._semi), $.getter))),
      ),

    // A line with only `get` is an accessor if nothing else can be
    getter: $ => prec.right(choice(accessor($, "get"), prec.dynamic(-1, "get"))),

    setter: $ =>
      prec.right(
        choice(accessor($, "set", $.parameter_with_optional_type, optional(",")), prec.dynamic(-1, "set")),
      ),

    // Its body can be in the line below
    for_statement: $ =>
      seq(
        "for",
        "(",
        repeat($.annotation),
        choice($.variable_declaration, $.multi_variable_declaration),
        "in",
        $._expression,
        ")",
        choice(";", $.control_structure_body),
      ),

    try_expression: $ =>
      prec.right(
        seq(
          "try",
          alias($._block, $.control_structure_body),
          choice(seq(repeat1($.catch_block), optional($.finally_block)), $.finally_block),
        ),
      ),

    // Theirs takes all that can be an accessor for one
    property_declaration: (_, original) => original.content,

    _declaration: ($, original) => ({
      ...original,
      members: original.members.filter(({ name }) => name !== "getter" && name !== "setter"),
    }),

    string_literal: $ =>
      seq(
        $._string_start,
        repeat(
          choice(
            $.string_content,
            $.character_escape_seq,
            alias(token.immediate("\\"), $.string_content),
            $._interpolation,
          ),
        ),
        $._string_end,
      ),

    character_escape_seq: _ => token.immediate(/\\(u[0-9a-fA-F]{4}|[bnrt'"\\$])/),
  },
});
