// https://spec.graphql.org/draft
const string = ($, quote, text, escape) =>
  seq(
    quote,
    repeat(choice(token.immediate(prec(1, text)), alias(token.immediate(prec(1, escape)), $.escape_sequence))),
    token.immediate(prec(2, quote)),
  );

// The braces of something with nothing in them, or only a comment, are what an example has, and a file
// half written
const with_empty = (rule, open, close) => choice(rule, seq(open, close));

module.exports = grammar(upstream, {
  name: "graphql",

  rules: {
    // What a template puts between the definitions
    document: $ => repeat1(choice($.definition, $.name)),

    executable_definition: ($, original) => seq(optional($.description), original),
    schema_extension: $ =>
      prec.right(
        seq(
          "extend",
          "schema",
          optional($.directives),
          optional(seq("{", repeat($.root_operation_type_definition), "}")),
        ),
      ),
    variable_definition: ($, original) => seq(optional($.description), original),
    fragment_definition: $ =>
      seq(
        "fragment",
        $.fragment_name,
        optional($.variable_definitions),
        $.type_condition,
        optional($.directives),
        $.selection_set,
      ),
    fragment_spread: $ =>
      seq("...", $.fragment_name, optional($.arguments), optional($.directives)),
    field: $ =>
      seq(
        optional($.alias),
        $.name,
        optional($.arguments),
        optional($.directives),
        optional($.selection_set),
      ),

    selection_set: (_, original) => with_empty(original, "{", "}"),
    fields_definition: (_, original) => with_empty(original, "{", "}"),
    input_fields_definition: (_, original) => with_empty(original, "{", "}"),
    enum_values_definition: (_, original) => with_empty(original, "{", "}"),
    arguments_definition: (_, original) => with_empty(original, "(", ")"),
    arguments: (_, original) => with_empty(original, "(", ")"),

    string_value: $ =>
      choice(
        string($, '"""', /[^"\\]+|""?|\\/, /\\"""/),
        string($, '"', /[^"\\\n]+/, /\\([^u\n]|u[0-9a-fA-F]{4}|u\{[0-9a-fA-F]+\})/),
      ),
  },
});
