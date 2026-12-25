// inherits: hlsl
// https://docs.shader-slang.org/en/latest/external/slang/docs/user-guide/
//
// Interfaces, extensions, generics with what they ask of a type, properties, and names with their type after.

const several = rule => seq(rule, repeat(seq(",", rule)));

const size_with_layout = ($, word) =>
  prec(13, seq(word, "(", field("type", $.type_descriptor), ",", field("layout", $._type_identifier), ")"));

const tokens_of_c = module.exports.grammar.rules._preproc_token.content.members;

module.exports = with_last(grammar(module.exports, {
  name: "slang",

  // In `struct A { } extern struct B { }` the second one isn't a name
  reserved: {
    global: _ => [
      "__deinit", "attribute_syntax", "cbuffer", "class", "enum", "extern", "interface", "static", "struct",
      "typedef", "union",
    ],
  },

  conflicts: ($, original) => [
    ...original,
    [$.expression, $.macro_arguments, $.macro_words, $.macro_declaration, $.arrow_parameter],
    [$.argument_list, $.macro_words, $.macro_declaration, $._mark],
    [$.expression, $.argument_list, $.macro_words, $.macro_declaration],
    [$._declaration_specifiers, $.type_descriptor, $.arrow_parameter],
    [$.effect_annotations, $.effect_annotation, $.generic_parameter],
    [$.expression, $.layout_specification],
    [$._declaration_specifiers, $._mark],
    [$._declaration_specifiers, $.expression],
    [$._declaration_specifiers, $.expression, $.arrow_parameter],
    [$._declarator, $.arrow_parameter],
    [$._mark, $.arrow_parameter],
    [$.expression, $.array_type_specifier],
    [$.expression, $.arrow_parameter],
    [$.expression, $.nested_type],
    [$.expression, $.type_constraint],
    [$.expression, $.where_clause],
    [$.field_expression, $.nested_type],
    [$.module_name, $.alias_declaration],
    [$.module_name, $._using_id_expression],
    [$.pack_type, $._mark],
    [$.parameter_list, $.accessor_parameter],
    [$.template_type, $.template_method],
    [$.type_definition, $.type_qualifier],
    [$.type_descriptor, $._bases_and_body],
    [$.type_descriptor, $.arrow_parameter],
    [$.type_descriptor, $.trailing_return_type],
    [$.type_specifier, $._type_alone],
    [$.type_specifier, $.array_type_specifier],
    [$.type_specifier, $.nested_type],
    [$.declaration, $.type_specifier, $._type_alone],
    [$.last_declaration, $.type_specifier, $._type_alone],
    [$._declarator, $.macro_words, $.arrow_parameter],
    [$._declarator, $.type_specifier, $.array_type_specifier],
    [$.argument_list, $.macro_declaration, $._mark],
    [$.macro_arguments, $.macro_declaration, $._mark, $.arrow_parameter],
    [$.declaration, $._declaration_specifiers, $._mark],
    [$.declaration, $._declaration_specifiers, $.expression],
    [$.expression, $.argument_list, $.macro_declaration],
    [$.expression, $.where_clause, $.type_constraint],
    [$.pack_type, $.generic_parameter, $._mark],
    [$.type_specifier, $.expression, $.array_type_specifier],
    [$.type_specifier, $.expression, $.nested_type],
    [$.declaration, $.type_definition, $._declaration_specifiers, $._mark],
    [$.declaration, $.type_definition, $._declaration_specifiers, $.expression],
    [$.expression, $.macro_arguments, $.macro_declaration, $.arrow_parameter],
    [$.field_expression, $.template_type, $.template_method, $.nested_type],
    [$.type_descriptor, $.macro_arguments, $.macro_declaration, $.arrow_parameter],
    [
      $.declaration, $.type_definition, $._declaration_specifiers, $._empty_declaration, $._type_alone,
      $.function_declaration, $.typealias_declaration, $._mark,
    ],
    [
      $.declaration, $.type_definition, $._declaration_specifiers, $.expression, $._empty_declaration,
      $._type_alone, $.function_declaration, $.typealias_declaration,
    ],
    [
      $.declaration, $.type_definition, $._declaration_specifiers, $.if_statement, $.switch_statement,
      $.while_statement, $.do_statement, $.for_statement,
    ],
    [
      $.declaration, $.type_definition, $._declaration_specifiers, $._empty_declaration,
      $.operator_cast_definition, $.operator_cast_declaration, $.constructor_or_destructor_definition,
      $._type_alone, $.function_declaration, $.property_declaration, $.typealias_declaration, $._mark,
    ],
    [
      $.declaration, $.type_definition, $._declaration_specifiers, $.expression, $._empty_declaration,
      $.operator_cast_definition, $.operator_cast_declaration, $.constructor_or_destructor_definition,
      $._type_alone, $.function_declaration, $.property_declaration, $.typealias_declaration,
    ],
    [
      $.declaration, $.type_definition, $._declaration_specifiers, $.if_statement, $.switch_statement,
      $.while_statement, $.do_statement, $.for_statement, $._empty_declaration, $._type_alone,
      $.function_declaration, $.typealias_declaration,
    ],
    [
      $.declaration, $.type_definition, $._declaration_specifiers, $.if_statement, $.switch_statement,
      $.while_statement, $.do_statement, $.for_statement, $._empty_declaration, $.operator_cast_definition,
      $.operator_cast_declaration, $.constructor_or_destructor_definition, $._type_alone,
      $.function_declaration, $.property_declaration, $.typealias_declaration,
    ],
  ],

  rules: {
    _top_level_item: ($, original) =>
      choice(
        original,
        $.function_declaration,
        $.property_declaration,
        $.type_param_declaration,
        $.typealias_declaration,
      ),
    // `attribute_syntax [A(b: int)] : AAttribute;`
    attribute_syntax: $ =>
      seq(
        "attribute_syntax",
        "[",
        field("name", $.identifier),
        optional(field("parameters", alias($.hinted_parameter_list, $.parameter_list))),
        "]",
        ":",
        field("type", $._type_identifier),
        ";",
      ),
    _block_item: ($, original) => choice(original, $.function_declaration, $.typealias_declaration),

    // `import a.b;`, `__exported import "a.slang";`
    import_declaration: $ =>
      seq(optional("__exported"), choice("__include", "implementing", "import"), $._path_of_module, ";"),
    module_declaration: $ => seq("module", $._path_of_module, ";"),
    _path_of_module: $ => field("name", choice($.module_name, $.string_literal)),
    // `namespace a.b { }`, `using a.b;`
    nested_namespace_specifier: (_, original) =>
      change_inside(original, it => (it.value === "::" ? choice(it, ".") : it)),
    _using_id_expression: ($, original) => choice(original, $.module_name),

    // A type goes with no `;` after it
    _empty_declaration: $ =>
      choice(
        prec(1, seq(optional($._modifiers), choice($.type_specifier, alias($.struct_to_link, $.struct_specifier)), ";")),
        prec.dynamic(-1, $._type_alone),
      ),
    // `extern struct A : B;`
    struct_to_link: $ => seq("struct", field("name", $._class_name), $.base_class_clause),
    _type_alone: $ =>
      seq(
        optional($._modifiers),
        choice(
          $.class_specifier,
          $.enum_specifier,
          $.extension_specifier,
          $.interface_specifier,
          $.struct_specifier,
          $.union_specifier,
        ),
      ),

    type_specifier: ($, original) =>
      choice(
        original,
        $.array_type_specifier,
        $.extension_specifier,
        $.function_type,
        $.interface_specifier,
        $.nested_type,
        $.pack_type,
      ),

    // `functype(int, B) -> C f`
    function_type: $ =>
      prec.right(
        seq(
          "functype",
          field("parameters", alias($.types_of_parameters, $.parameter_list)),
          "->",
          field("type", $.type_specifier),
        ),
      ),
    types_of_parameters: $ =>
      seq("(", optional(several(seq(optional(choice("in", "inout", "out")), $.type_descriptor))), ")"),

    // `A.Differential b`
    nested_type: $ =>
      prec.left(
        seq(
          field("scope", choice($._type_identifier, $.nested_type, $.primitive_type, $.template_type)),
          ".",
          field("name", choice($._type_identifier, $.template_type)),
        ),
      ),

    // `interface A : B where T : C { ... }`
    interface_specifier: $ => seq("interface", $._class_declaration),
    extension_specifier: $ =>
      prec.right(
        seq(
          choice("__extension", "extension"),
          optional(field("parameters", $.template_argument_list)),
          field("name", $.type_specifier),
          optional($.base_class_clause),
          repeat($.where_clause),
          field("body", $.field_declaration_list),
        ),
      ),
    // `struct A : B = C;` is told what it is when the program is linked
    _bases_and_body: $ =>
      prec.right(
        seq(
          optional($.base_class_clause),
          repeat($.where_clause),
          choice($._class_body, seq("=", field("value", $.type_specifier))),
        ),
      ),
    // `struct [raypayload] A { }`
    _class_declaration: ($, original) => seq(optional($.hlsl_attribute), original),
    // `sizeof(A, Std430DataLayout)`
    alignof_expression: ($, original) => choice(original, size_with_layout($, "alignof")),
    sizeof_expression: ($, original) => choice(original, size_with_layout($, "sizeof")),
    // `A : B.C, D & E`
    base_class_clause: ($, original) =>
      change_inside(original, it =>
        it.name === "_class_name" ? seq(choice(it, $.nested_type), repeat(seq("&", $._class_name))) : it,
      ),

    // `enum A : int, B`
    _enum_base_clause: ($, original) => prec.right(seq(original, repeat(seq(",", $._class_name)))),

    // `uint[4] a`
    array_type_specifier: $ =>
      prec.right(
        seq(
          field("type", choice($._type_identifier, $.nested_type, $.primitive_type, $.template_type)),
          repeat1(seq("[", field("size", optional($.expression)), "]")),
        ),
      ),

    // `each T`, `expand vector<each T, 3>`
    pack_type: $ => prec.right(seq(choice("each", "expand"), field("type", $.type_specifier))),

    // `<T : A & B, let N : int = 4>`
    template_argument_list: ($, original) =>
      change_inside(original, it => (it.name === "type_descriptor" ? choice(it, $.generic_parameter) : it)),
    generic_parameter: $ =>
      choice(
        seq(
          "let",
          optional("each"),
          field("name", $.identifier),
          optional(seq(":", field("type", $.type_descriptor))),
          optional(seq("=", field("default_value", $.expression))),
        ),
        seq(
          optional(choice("each", "typename")),
          field("name", $._type_identifier),
          choice(
            seq(":", $._requirements, optional(seq("=", field("default_type", $.type_descriptor)))),
            seq("=", field("default_type", $.type_descriptor)),
          ),
        ),
        seq(
          field("type", choice($._type_identifier, $.primitive_type)),
          field("name", $.identifier),
          optional(seq("=", field("default_value", $.expression))),
        ),
      ),
    _requirements: $ => {
      const requirement = field("requirement", $.type_specifier);

      return prec.right(seq(requirement, repeat(seq("&", requirement))));
    },

    // `where T : A, B`, `where nonempty(T)`
    where_clause: $ =>
      prec.right(
        seq(
          "where",
          choice(
            seq(optional("optional"), $.call_expression),
            seq($.call_expression, "implicit"),
            seq($.type_constraint, repeat(seq(",", $._requirements))),
          ),
        ),
      ),
    type_constraint: $ =>
      prec.right(
        seq(
          optional("optional"),
          field("type", choice($.call_expression, $.type_specifier)),
          choice(":", "=="),
          choice($._requirements, $.number_literal),
        ),
      ),
    constraint_declaration: $ => seq("__constraint", $.type_constraint, ";"),

    _function_declarator_seq: ($, original) =>
      prec.right(seq(original, optional($.throws_clause), repeat($.where_clause))),
    trailing_return_type: $ => seq("->", optional($._modifiers), field("type", $.type_descriptor)),
    _modifiers: ($, original) =>
      repeat1(
        choice(
          original.content,
          "dyn",
          "internal",
          "no_diff",
          "override",
          "private",
          "public",
          "some",
          $.builtin_modifier,
          $.generic_modifier,
          $.layout_specification,
        ),
      ),
    // `__intrinsic_op(cmp)`: what the modules of the language itself say of a function or a type
    builtin_modifier: $ =>
      choice(
        seq(
          choice(
            "__attributeTarget", "__builtin_requirement", "__builtin_type", "__cuda_sm_version", "__glsl_extension",
            "__glsl_version", "__implicit_conversion", "__intrinsic_type", "__magic_enum", "__magic_type", "__spirv_version",
            "__wgsl_extension",
          ),
          $.argument_list,
        ),
        prec.right(seq(choice("__intrinsic_op", "__target_intrinsic"), optional($.argument_list))),
        "__constref", "__prefix", "__postfix", "__ref",
      ),
    // `__generic<T : A>`
    generic_modifier: $ => seq("__generic", field("parameters", $.template_argument_list)),

    // `layout(location = 0, std140) uniform A { ... } a;`
    layout_specification: $ => seq("layout", $.layout_qualifiers),
    layout_qualifiers: $ => seq("(", several($.qualifier), ")"),
    qualifier: $ => choice("shared", $.identifier, seq($.identifier, "=", $.expression)),

    // `func a<T>(b : inout int) throws E -> T { ... }`
    function_declaration: $ =>
      prec.right(
        seq(
          optional($._modifiers),
          "func",
          field("name", choice($.identifier, $.operator_name)),
          optional(field("type_parameters", $.template_argument_list)),
          field("parameters", alias($.hinted_parameter_list, $.parameter_list)),
          optional($.throws_clause),
          optional($.trailing_return_type),
          repeat($.where_clause),
          choice(field("body", $.compound_statement), ";"),
        ),
      ),
    hinted_parameter_list: $ =>
      seq(
        "(",
        optional(several(choice($.parameter_declaration, alias($.hinted_parameter, $.parameter_declaration)))),
        ")",
      ),
    hinted_parameter: $ =>
      seq(
        optional($._modifiers),
        field("declarator", $.identifier),
        ":",
        optional($._modifiers),
        field("type", $.type_descriptor),
        optional($.semantics),
        optional(seq("=", field("default_value", choice($.expression, $.initializer_list)))),
      ),
    throws_clause: $ => seq("throws", field("type", $.type_specifier)),

    // `let a = 1;`, `var b : int;`
    declaration: ($, original) =>
      choice(
        original,
        seq(optional($._modifiers), choice("let", "var"), several(field("declarator", $.hinted_declarator)), ";"),
        seq(optional($._modifiers), $.attribute_syntax),
        // `layout(local_size_x = 1) in;`
        seq($._modifiers, ";"),
        // `uniform A { ... } a;`
        seq(
          $._modifiers,
          field("name", $._type_identifier),
          field("body", $.field_declaration_list),
          optional(field("declarator", choice($.identifier, $.array_declarator))),
          ";",
        ),
      ),
    hinted_declarator: $ =>
      prec.right(
        seq(
          field("name", $.identifier),
          optional(seq(":", field("type", $.type_descriptor))),
          optional(seq("=", field("value", choice($.expression, $.initializer_list)))),
        ),
      ),
    // `if (let a = b)`
    condition_clause: ($, original) => choice(original, seq("(", "let", $.hinted_declarator, ")")),

    type_definition: ($, original) => seq(optional($._modifiers), original),
    type_param_declaration: $ =>
      seq("type_param", field("name", $._type_identifier), optional(seq(":", $._requirements)), ";"),
    typealias_declaration: $ =>
      seq(
        optional($._modifiers),
        "typealias",
        field("name", $._type_identifier),
        optional(field("parameters", $.template_argument_list)),
        "=",
        choice(
          field("type", $.type_descriptor),
          seq(field("type", $.type_specifier), repeat1(seq("&", field("type", $.type_specifier)))),
        ),
        ";",
      ),

    // What a type has
    _field_declaration_list_item: ($, original) =>
      choice(
        original,
        $.associatedtype_declaration,
        $.constraint_declaration,
        $.deinit_declaration,
        $.function_declaration,
        $.init_declaration,
        $.property_declaration,
        $.subscript_declaration,
        $.typealias_declaration,
        alias($.field_with_let, $.field_declaration),
        alias($.type_in_type, $.field_declaration),
      ),
    field_with_let: $ =>
      seq(optional($._modifiers), choice("let", "var"), several(field("declarator", $.hinted_declarator)), ";"),
    // A type goes with no `;` after it
    type_in_type: $ => prec.dynamic(-1, field("type", $._type_alone)),

    associatedtype_declaration: $ =>
      seq(
        optional($._modifiers),
        "associatedtype",
        field("name", $._type_identifier),
        optional(seq(":", $._requirements)),
        repeat($.where_clause),
        optional(seq("=", field("type", $.type_descriptor))),
        ";",
      ),
    init_declaration: $ =>
      seq(
        optional($._modifiers),
        "__init",
        optional(field("type_parameters", $.template_argument_list)),
        field("parameters", $.parameter_list),
        repeat($.where_clause),
        choice(field("body", $.compound_statement), ";"),
      ),
    deinit_declaration: $ => seq(optional($._modifiers), "__deinit", field("body", $.compound_statement)),
    property_declaration: $ =>
      seq(
        optional($._modifiers),
        "property",
        optional($._modifiers),
        choice(
          seq(field("name", $.identifier), ":", field("type", $.type_descriptor)),
          seq(field("type", $.type_specifier), field("name", $.identifier)),
        ),
        choice(field("body", $.accessor_list), ";"),
      ),
    subscript_declaration: $ =>
      seq(
        optional($._modifiers),
        "__subscript",
        optional(field("type_parameters", $.template_argument_list)),
        field("parameters", $.parameter_list),
        optional($.trailing_return_type),
        repeat($.where_clause),
        field("body", $.accessor_list),
      ),
    accessor_list: $ => seq("{", repeat($.accessor), "}"),
    accessor: $ =>
      seq(
        optional($._modifiers),
        field("kind", choice("get", "ref", "set")),
        optional(field("parameters", choice($.accessor_parameter, $.parameter_list))),
        choice(field("body", $.compound_statement), ";"),
      ),
    accessor_parameter: $ => seq("(", optional($.identifier), ")"),

    // Words of the language only before a type: `in.x`, `A internal = {}`
    ...with_names(["in", "internal", "layout", "out"]),

    // `this = {};`
    assignment_expression: ($, original) =>
      change_inside(original, it => (it.name === "_assignment_left_expression" ? choice(it, $.this) : it)),

    // `a is T`, `a as T`
    _expression_not_binary: ($, original) =>
      choice(
        original,
        $.as_expression,
        $.is_expression,
        $.marked_expression,
        $.spirv_asm_expression,
        alias($.arrow_lambda, $.lambda_expression),
      ),
    as_expression: $ => prec.left(8, seq(field("value", $.expression), "as", field("type", $.type_specifier))),
    is_expression: $ => prec.left(8, seq(field("value", $.expression), "is", field("type", $.type_specifier))),

    // `no_diff a(b)`, `try a()`, `expand f(each b)`
    marked_expression: $ =>
      prec.right(14, seq(field("mark", $._mark), field("value", $.expression))),
    _mark: _ => choice("each", "expand", "no_diff", "try"),

    // `T operator+<T>(T a, T b)`
    _declarator: ($, original) => choice(original, alias($.operator_with_types, $.template_function)),
    operator_with_types: $ =>
      seq(field("name", $.operator_name), field("arguments", $.template_argument_list)),

    // `[[a b]]`
    attribute_declaration: ($, original) =>
      change_inside(original, it => (it.value === "," ? optional(it) : it)),

    // `(int a) => a + 1`
    arrow_lambda: $ =>
      prec.right(
        seq(
          field("parameters", alias($.arrow_parameters, $.parameter_list)),
          "=>",
          field("body", choice($.compound_statement, $.expression)),
        ),
      ),
    arrow_parameters: $ => seq("(", optional(several(alias($.arrow_parameter, $.parameter_declaration))), ")"),
    arrow_parameter: $ =>
      seq(optional($._modifiers), field("type", $.type_specifier), field("declarator", $.identifier)),

    spirv_asm_expression: $ => seq("spirv_asm", field("body", $.asm_block)),
    asm_block: $ => seq("{", repeat(choice($._asm_token, "$", "$$")), "}"),
    _asm_token: _ => prec.right(choice(...tokens_of_c.filter(it => !["{", "}"].includes(it.value)))),

    _non_case_statement: ($, original) =>
      choice(
        original,
        $.defer_statement,
        $.do_catch_statement,
        $.for_in_statement,
        $.intrinsic_statement,
        $.target_switch_statement,
      ),
    // `break outer;`
    break_statement: $ => seq("break", optional(field("label", $._statement_identifier)), ";"),
    // `do { ... } catch (a : E) { ... }`
    do_catch_statement: $ => prec.right(seq("do", field("body", $.compound_statement), repeat1($.catch_clause))),
    catch_clause: $ =>
      seq(
        "catch",
        optional(field("parameters", alias($.hinted_parameter_list, $.parameter_list))),
        field("body", $.compound_statement),
      ),
    // `for (a in b)`
    for_in_statement: $ =>
      seq("for", "(", field("name", $.identifier), "in", field("value", $.expression), ")", field("body", $.statement)),
    // `float.maxValue`
    field_expression: ($, original) =>
      change_inside(original, it => (it.name === "argument" ? choice(it, field("argument", $.primitive_type)) : it)),
    defer_statement: $ => seq("defer", field("body", $.statement)),
    // `__target_switch { case hlsl: ... }`
    target_switch_statement: $ =>
      seq(choice("__stage_switch", "__target_switch"), field("body", $.compound_statement)),
    // `__intrinsic_asm "a", b;`
    intrinsic_statement: $ => seq("__intrinsic_asm", several($.expression), ";"),
  },
}));
