module.exports = grammar(upstream, {
  name: "c_sharp",

  rules: {
    // What a page puts in is an expression alone, `<%= a.b() %>`, and its script and a doc show members
    compilation_unit: ($, original) => choice(original, $.expression),
    _top_level_item_no_statement: ($, original) => choice(original, $.property_declaration),
    local_declaration_statement: $ =>
      seq(
        repeat($.attribute_list),
        optional("await"),
        optional("using"),
        repeat($.modifier),
        $.variable_declaration,
        ";",
      ),
    _local_function_declaration: $ =>
      seq(
        repeat($.attribute_list),
        repeat($.modifier),
        field("type", $.type),
        optional($.explicit_interface_specifier),
        $._method_signature,
      ),
  },
});
