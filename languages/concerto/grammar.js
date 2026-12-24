// https://github.com/accordproject/concerto/blob/main/packages/concerto-cto/src/parser.pegjs
const field_of = ($, type, ...validators) =>
  seq(
    optional($.decorators),
    "o",
    type,
    optional($.array_indicator),
    field("name", $.identifier),
    ...validators.map(optional),
    optional($.size_validator),
    optional("optional"),
  );

module.exports = grammar(upstream, {
  name: "concerto",

  externals: $ => [$.import_path],

  rules: {
    // Version 1.0.0-a.b of c goes up to its last point: c@1.0.0-a.b.D
    _import: $ => choice($.import_all, $.import_types, $.import_single),
    import_types: $ =>
      seq(
        "import",
        $.import_path,
        ".",
        "{",
        $.type_list,
        "}",
        optional($.from_uri),
      ),

    string_field: $ =>
      field_of($, "String", $.string_default, $.regex_validator, $.length_validator),
    boolean_field: $ => field_of($, "Boolean", $.boolean_default),
    datetime_field: $ => field_of($, "DateTime", $.string_default),
    integer_field: $ => field_of($, "Integer", $.integer_default, $.range_validator),
    long_field: $ => field_of($, "Long", $.integer_default, $.range_validator),
    double_field: $ => field_of($, "Double", $.real_default, $.range_validator),
    object_field: $ => field_of($, field("type", $.type_identifier), $.string_default),

    relationship_field: $ =>
      seq(
        optional($.decorators),
        "-->",
        field("type", $.type_identifier),
        optional($.array_indicator),
        field("name", $.identifier),
        optional($.size_validator),
        optional("optional"),
      ),

    size_validator: $ =>
      seq(
        "size",
        "=",
        "[",
        optional(field("min", $.signed_integer)),
        ",",
        optional(field("max", $.signed_integer)),
        "]",
      ),

    _identifier_token: _ => /[\p{L}\p{Nl}$_][\p{L}\p{Nl}\p{Mn}\p{Mc}\p{Nd}\p{Pc}$]*/,
    namespace_path: _ =>
      /[\p{L}$_][\p{L}\p{M}\p{N}$_]*(\.[\p{L}$_][\p{L}\p{M}\p{N}$_]*)*(@[0-9]+[A-Za-z0-9._+-]*)?/,

    regex_literal: $ =>
      seq("/", $.regex_pattern, token.immediate("/"), optional($.regex_flags)),
    regex_pattern: _ => token.immediate(/([^\/\\\[\n]|\\.|\[([^\]\\\n]|\\.)*\])+/),
    regex_flags: _ => token.immediate(/[a-z]+/),
  },
});
