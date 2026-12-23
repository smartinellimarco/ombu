// `typedef NS_ENUM(NSInteger, Kind) { ... };`: a macro that is a whole type, with its name.
module.exports = grammar(upstream, {
  name: "objc",

  rules: {
    type_definition: ($, original) =>
      choice(
        original,
        seq(
          "typedef",
          field("type", alias($._macro_enum, $.enum_specifier)),
          optional($._declaration_modifiers),
          ";",
        ),
      ),

    _macro_enum: $ =>
      seq(
        choice(
          "CF_CLOSED_ENUM",
          "CF_ENUM",
          "CF_OPTIONS",
          "NS_CLOSED_ENUM",
          "NS_ENUM",
          "NS_ERROR_ENUM",
          "NS_OPTIONS",
        ),
        "(",
        field("underlying_type", choice($._type_identifier, $.primitive_type, $.sized_type_specifier)),
        optional(seq(",", field("name", $._type_identifier))),
        ")",
        field("body", $.enumerator_list),
      ),
  },
});
