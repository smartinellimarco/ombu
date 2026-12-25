// inherits: _c
// https://ispc.github.io/ispc.html

const TYPES = ["int8", "int16", "int32", "int64", "uint8", "uint16", "uint32", "uint64", "uint", "float16"];
const OPERATORS = [
  "!", "!=", "%", "%=", "&", "&&", "&=", "*", "*=", "+", "++", "+=", "-", "--", "-=", "/", "/=", "<", "<<", "<<=", "<=",
  "=", "==", ">", ">=", ">>", ">>=", "^", "^=", "|", "|=", "||", "~",
];

const listed = rule => seq(rule, repeat(seq(",", rule)));

module.exports = with_last(grammar(with_macros(upstream), {
  name: "ispc",

  externals: ($, original) => [...original, $._start_of_range],

  conflicts: ($, original) => [
    ...original,
    [$._declaration_modifiers, $.export_declaration],
    [$.expression, $.short_vector],
    [$.expression, $.template_function],
    [$.type_qualifier, $.new_expression],
    [$.type_specifier, $.short_vector],
    [$.expression, $.short_vector, $.template_function],
    [$.type_specifier, $.expression, $.short_vector],
  ],

  rules: {
    _top_level_item: ($, original) =>
      choice(original, $.export_declaration, $.template_declaration, $.template_instantiation),
    _block_item: ($, original) => choice(original, $.template_declaration, $.template_instantiation),

    // `export A;`, `export { A, struct B };`
    export_declaration: $ =>
      seq("export", choice(seq(optional("static"), $.type_specifier), seq("{", listed($.type_specifier), "}")), ";"),

    _declaration_modifiers: ($, original) => choice(original, "export", "noinline", "task", "__regcall"),

    type_qualifier: ($, original) => choice(original, "uniform", "varying", "unmasked", $.soa_qualifier),
    soa_qualifier: $ => seq("soa", "<", $.expression, alias(token(prec(1, ">")), ">")),

    primitive_type: (_, original) => token(choice(original.content, ...TYPES)),

    // `float<3>`
    type_specifier: ($, original) => choice(original, $.short_vector),
    short_vector: $ =>
      seq(
        field("type", choice($.primitive_type, $.sized_type_specifier, $._type_identifier)),
        "<",
        field("size", choice($.number_literal, $.identifier)),
        alias(token(prec(1, ">")), ">"),
      ),

    // `int a = 1`, as a parameter
    parameter_declaration: ($, original) =>
      seq(original, optional(seq("=", field("default_value", choice($.expression, $.initializer_list))))),

    // `__declspec(safe, cost1)`
    ms_declspec_modifier: $ => seq("__declspec", "(", listed($.identifier), ")"),

    // `cif`, `cwhile`, `cdo` and `cfor` look first at whether all the lanes agree
    if_statement: ($, original) =>
      change_inside(original, it => (it.value === "if" ? choice("if", "cif") : it)),
    while_statement: ($, original) =>
      change_inside(original, it => (it.value === "while" ? choice("while", "cwhile") : it)),
    do_statement: ($, original) =>
      change_inside(original, it => (it.value === "do" ? choice("do", "cdo") : it)),
    for_statement: ($, original) =>
      change_inside(original, it => (it.value === "for" ? choice("for", "cfor") : it)),

    _non_case_statement: ($, original) =>
      choice(original, $.foreach_statement, $.foreach_instance_statement, $.unmasked_statement),

    foreach_statement: $ =>
      seq(choice("foreach", "foreach_tiled"), "(", listed($.foreach_range), ")", field("body", $.statement)),
    foreach_range: $ =>
      seq(
        field("name", $.identifier),
        "=",
        field("start", choice($.expression, alias($._start_of_range, $.number_literal))),
        "...",
        field("end", $.expression),
      ),

    // `foreach_active (i)`, `foreach_unique (a in b)`
    foreach_instance_statement: $ =>
      seq(
        choice("foreach_active", "foreach_unique"),
        "(",
        field("name", $.identifier),
        optional(seq("in", field("value", $.expression))),
        ")",
        field("body", $.statement),
      ),

    unmasked_statement: $ => seq("unmasked", field("body", $.compound_statement)),

    _expression_not_binary: ($, original) =>
      choice(
        original,
        $.delete_expression,
        $.launch_expression,
        $.llvm_expression,
        $.new_expression,
        $.sync_expression,
        $.template_function,
      ),

    // `uniform new varying int[4]`
    new_expression: $ =>
      prec.right(
        16,
        seq(
          repeat(choice("uniform", "varying")),
          "new",
          repeat($.type_qualifier),
          field("type", $.type_specifier),
          repeat("*"),
          optional(field("declarator", $.new_declarator)),
          optional(field("arguments", choice($.argument_list, $.initializer_list))),
        ),
      ),
    new_declarator: $ => prec.right(repeat1(seq("[", field("length", $.expression), "]"))),
    delete_expression: $ => prec.right(14, seq("delete", optional(seq("[", "]")), $.expression)),

    // `launch[4, 4] a(b)`
    launch_expression: $ =>
      prec.right(14, seq("launch", repeat(seq("[", listed($.expression), "]")), field("call", $.expression))),
    sync_expression: _ => "sync",

    // `@llvm.sqrt.v4f32(a)`
    llvm_expression: $ => prec(15, seq(field("function", $.llvm_identifier), field("arguments", $.argument_list))),
    llvm_identifier: _ => /[%@][-a-zA-Z$._][-a-zA-Z$._0-9]*/,

    _declarator: ($, original) =>
      choice(original, $.operator_name, $.reference_declarator, $.template_function),
    _field_declarator: ($, original) =>
      choice(original, alias($.reference_field_declarator, $.reference_declarator)),
    _abstract_declarator: ($, original) =>
      choice(original, alias($.abstract_reference_declarator, $.reference_declarator)),
    operator_name: _ => seq("operator", choice(...OPERATORS)),
    reference_declarator: $ => prec.dynamic(1, prec.right(seq("&", field("declarator", $._declarator)))),
    reference_field_declarator: $ => prec.right(seq("&", field("declarator", $._field_declarator))),
    abstract_reference_declarator: $ => prec.right(seq("&", optional(field("declarator", $._abstract_declarator)))),

    template_declaration: $ =>
      seq(
        "template",
        field("parameters", $.template_parameter_list),
        choice($.declaration, $.function_definition, $.template_declaration),
      ),
    template_instantiation: $ =>
      seq("template", $._declaration_specifiers, field("declarator", $._declarator), ";"),
    template_parameter_list: $ =>
      seq(
        "<",
        optional(listed(choice($.parameter_declaration, $.type_parameter_declaration))),
        alias(token(prec(1, ">")), ">"),
      ),
    type_parameter_declaration: $ => seq("typename", optional($._type_identifier)),

    template_function: $ => seq(field("name", $.identifier), field("arguments", $.template_argument_list)),
    template_argument_list: $ =>
      seq(
        "<",
        optional(listed(choice(prec.dynamic(3, $.type_descriptor), prec.dynamic(1, $.expression)))),
        alias(token(prec(1, ">")), ">"),
      ),
  },
}));
