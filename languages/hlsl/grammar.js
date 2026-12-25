// inherits: _cpp
// https://learn.microsoft.com/windows/win32/direct3dhlsl/dx-graphics-hlsl-reference
//
// Where a buffer is, the macros Unity writes its buffers with, and the samplers, techniques and passes of the
// effects of Direct3D 9.

const QUALIFIERS = [
  "centroid", "column_major", "globallycoherent", "groupshared", "line", "lineadj", "linear", "nointerpolation",
  "noperspective", "point", "precise", "row_major", "sample", "shared", "snorm", "triangle", "triangleadj", "uniform",
  "unorm",
];

const WITH_ATTRIBUTES = [
  "do_statement", "for_statement", "if_statement", "switch_statement", "while_statement",
];

const with_names = names =>
  Object.fromEntries(
    ["_assignment_left_expression", "_declarator", "expression"].map(rule => [
      rule,
      ($, original) => choice(original, alias(choice(...names), $.identifier)),
    ]),
  );

module.exports = with_last(grammar(with_cpp_macros(upstream), {
  name: "hlsl",

  // In `[[vk::binding(0)]] cbuffer A { }` it isn't a type
  reserved: {
    global: _ => ["cbuffer"],
  },

  conflicts: ($, original) => [
    ...original,
    [$._declarator, $._annotated_declarator],
    [$._declarator, $.qualifiers],
    [$._declarator, $.template_type, $.template_function],
    [$.effect_annotation, $.effect_annotations],
    [$.expression, $.effect_annotations],
    [$.expression, $.explicit_object_parameter_declaration],
    [$.expression, $.qualifiers],
    [$.expression, $.semantics],
    [$.expression, $.template_type, $.template_function, $.semantics],
    [$.subscript_designator, $.hlsl_attribute],
    [
      $.declaration, $._declaration_specifiers, $.if_statement, $.switch_statement, $.while_statement,
      $.do_statement, $.for_statement,
    ],
    [
      $.declaration, $._declaration_specifiers, $.if_statement, $.switch_statement, $.while_statement,
      $.do_statement, $.for_statement, $.operator_cast_definition, $.operator_cast_declaration,
      $.constructor_or_destructor_definition,
    ],
  ],

  rules: {
    _top_level_item: ($, original) => choice(original, $.cbuffer_specifier, $.technique_definition),

    // `cbuffer Camera : register(b0, space1) { ... }`
    cbuffer_specifier: $ =>
      prec.right(
        choice(
          seq(
            choice("cbuffer", "tbuffer"),
            optional($.attribute_declaration),
            optional(field("name", $._class_name)),
            optional($.semantics),
            field("body", $.field_declaration_list),
            optional(";"),
          ),
          seq(
            choice("CBUFFER_START", "GLOBAL_CBUFFER_START"),
            "(",
            field("name", $._type_identifier),
            optional(seq(",", $.expression)),
            ")",
            field("body", $.macro_buffer),
          ),
        ),
      ),
    macro_buffer: $ => seq(repeat($._field_declaration_list_item), "CBUFFER_END"),

    // They go before a type, and not after it as `const` does
    _modifiers: ($, original) => repeat1(choice(original.content, "in", "inout", "out", $.hlsl_attribute, $.qualifiers)),
    qualifiers: _ => choice(...QUALIFIERS),

    // `float4 a : POSITION`, `Texture2D a : register(t0) : packoffset(c0)`
    semantics: $ => prec.right(repeat1(seq(":", $.identifier, optional($.argument_list)))),
    _function_declarator_seq: ($, original) => prec.right(seq(original, optional($.semantics))),
    parameter_declaration: ($, original) => prec.right(seq(original, optional($.semantics))),
    declaration: ($, original) =>
      choice(
        original,
        seq(
          $._declaration_specifiers,
          field("declarator", $._declarator),
          $.semantics,
          repeat(seq(",", field("declarator", $._declarator), optional($.semantics))),
          ";",
        ),
        // `[[vk::binding(0)]] cbuffer A { ... }`
        prec.right(seq($._modifiers, $.cbuffer_specifier)),
      ),

    // `float a : A < string UIName = "A"; ui_min = 0; > = 1;`: what an effect says of it to who edits it
    init_declarator: ($, original) => choice(original, $._annotated_declarator),
    _annotated_declarator: $ =>
      seq(
        field("declarator", choice($.identifier, $.array_declarator)),
        optional($.semantics),
        $.effect_annotations,
        optional(choice(field("value", $.state_list), seq("=", field("value", choice($.expression, $.initializer_list))))),
      ),
    effect_annotations: $ => seq("<", repeat(choice($.effect_annotation, $.identifier)), ">"),
    effect_annotation: $ =>
      seq(
        optional(field("type", choice($._type_identifier, $.primitive_type))),
        field("name", $.identifier),
        "=",
        field("value", choice($.expression, $.initializer_list)),
        ";",
      ),
    // `: read(caller) : write(caller)`
    bitfield_clause: (_, original) => prec.right(repeat1(original)),

    // There are no pointers to a member, so in `(int a::` nothing is one
    _abstract_declarator: (_, original) =>
      choice(...original.members.filter(it => it.value !== "qualified_identifier")),

    // `RWTexture2D<unorm float4>`
    type_descriptor: ($, original) =>
      change_inside(original, it => (it.name === "type_qualifier" ? choice(it, $.qualifiers) : it)),

    // `sample` and `point` are words of the language only before a type
    ...with_names(["line", "point", "sample", "shared", "triangle"]),

    // `[numthreads(8, 8, 1)]`, `[unroll]`, `[a, b]`
    hlsl_attribute: $ => seq("[", $.expression, repeat(seq(",", $.expression)), "]"),
    ...Object.fromEntries(
      WITH_ATTRIBUTES.map(name => [name, ($, original) => seq(repeat($.hlsl_attribute), original)]),
    ),

    _non_case_statement: ($, original) => choice(original, $.discard_statement),
    discard_statement: _ => seq("discard", ";"),

    // `sampler s = sampler_state { MipFilter = LINEAR; };`
    _expression_not_binary: ($, original) => choice(original, $.compile_expression, $.sampler_state),

    sampler_state: $ => seq("sampler_state", $.state_list),

    // `1.#INF`
    number_literal: (_, original) =>
      token(choice(original.content, /[0-9]+\.[0-9]*#(IND|INF|QNAN|SNAN)[fFhHlL]?/)),

    state_list: $ => seq("{", repeat($.state_assignment), "}"),

    state_assignment: $ =>
      seq(
        field("name", $.identifier),
        optional(seq("[", $.number_literal, "]")),
        "=",
        field("value", choice($.expression, seq("<", $.identifier, ">"))),
        ";",
      ),

    technique_definition: $ =>
      prec.right(
        seq(
          choice("technique", "Technique", "technique10", "technique11"),
          optional(field("name", $.identifier)),
          optional($.effect_annotations),
          field("body", $.pass_list),
          optional(";"),
        ),
      ),

    pass_list: $ => seq("{", repeat($.pass_definition), "}"),

    pass_definition: $ =>
      seq(
        choice("pass", "Pass"),
        optional(field("name", $.identifier)),
        optional($.effect_annotations),
        field("body", alias($._pass_body, $.state_list)),
        optional(";"),
      ),

    _pass_body: $ => seq("{", repeat(choice($.state_assignment, $.state_call)), "}"),

    state_call: $ => seq(field("function", $.identifier), $.argument_list, ";"),

    // `compile vs_2_0 vertex()`
    compile_expression: $ => seq("compile", field("profile", $.identifier), field("function", $.identifier), $.argument_list),
  },
}));
