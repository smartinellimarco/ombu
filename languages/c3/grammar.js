// https://github.com/c3lang/c3c/blob/master/src/compiler/parse_global.c
module.exports = grammar(upstream, {
  name: "c3",

  rules: {
    // <.Foo> is of the group Foo, and <char SIZE, Type> says of what type is a value
    generic_param_list: ($, original) =>
      choice(original, seq("<", ".", field("group", choice($.ident, $.type_ident, $.const_ident)), ">")),
    _generic_param: ($, original) => choice(original, seq(field("type", $.type), $.const_ident)),

    attrdef_declaration: $ =>
      seq(
        optional($.doc_comment),
        choice("attrdef", "attrmacro"),
        field("name", $.at_type_ident),
        optional($.attribute_param_list),
        optional($.generic_param_list),
        optional($.attributes),
        optional(seq("=", $.attribute_list)),
        ";",
      ),

    ct_case_stmt: $ =>
      seq(
        choice(seq("$case", choice($.expression, $.case_range), ":"), seq("$default", ":")),
        optional($.ct_stmt_body),
      ),
  },
});
