// inherits: _javascript

module.exports = grammar(upstream, {
  name: "javascript",

  rules: {
    ...modern,

    import_statement: $ =>
      seq(
        "import",
        choice(
          seq(optional(choice(...PHASES)), $.import_clause, $._from_clause),
          field("source", $.string),
        ),
        optional($.import_attribute),
        $._semicolon,
      ),
    import_clause: $ =>
      choice(
        $.namespace_import,
        $.named_imports,
        seq(name($), optional(seq(",", choice($.namespace_import, $.named_imports)))),
      ),

    // `<this.a/>`
    nested_identifier: ($, original) =>
      choice(
        original,
        prec(
          "member",
          seq(field("object", $.this), ".", field("property", alias($.identifier, $.property_identifier))),
        ),
      ),

    field_definition: $ =>
      seq(
        repeat(field("decorator", $.decorator)),
        optional("static"),
        optional("accessor"),
        field("property", $._property_name),
        optional($._initializer),
      ),
  },
});
