// inherits: _c
// https://registry.khronos.org/OpenGL/specs/gl/GLSLangSpec.4.60.html

const STORAGES = [
  "attribute", "buffer", "centroid", "coherent", "flat", "highp", "in", "inout", "invariant", "lowp", "mediump",
  "noperspective", "out", "patch", "precise", "precision", "readonly", "sample", "shared", "smooth", "uniform",
  "varying", "writeonly",
];

// Of the extensions of ray tracing
const EXTENSION_STORAGES = [
  "callableData", "callableDataIn", "hitAttribute", "rayPayload", "rayPayloadIn", "shaderRecord", "taskPayloadShared",
].flatMap(it => [`${it}EXT`, `${it}NV`]);

module.exports = with_last(grammar(with_macros(upstream), {
  name: "glsl",

  conflicts: ($, original) => [
    ...original,
    [$.expression, $.argument_list, $.macro_words, $.macro_declaration],
    [$._declarator, $.type_specifier, $.array_type_specifier],
    [$._declaration_specifiers, $._declarator],
    [$.expression, $.argument_list, $.macro_declaration],
    [$.declaration, $._declaration_specifiers, $.expression],
    [$.type_specifier, $.expression, $.array_type_specifier],
    [$.type_specifier, $.array_type_specifier],
    [$.expression, $.array_type_specifier],
  ],

  rules: {
    _top_level_item: ($, original) => choice(original, $.preproc_extension),

    // #extension GL_EXT_ray_tracing : require
    preproc_extension: $ =>
      seq(
        field("directive", alias(/#[ \t]*extension/, $.preproc_directive)),
        field("extension", $.identifier),
        ":",
        field("behavior", $.extension_behavior),
        $._line_end,
      ),
    extension_behavior: _ => choice("disable", "enable", "require", "warn"),

    // They go before a type, and not after it as `const` does
    _modifiers: ($, original) =>
      repeat1(
        choice(
          original.content,
          ...STORAGES,
          $.extension_storage_class,
          $.layout_specification,
          $.subroutine_specifier,
        ),
      ),
    extension_storage_class: _ => choice(...EXTENSION_STORAGES),

    // `subroutine(a, b)`
    subroutine_specifier: $ =>
      prec.right(seq("subroutine", optional(seq("(", $.identifier, repeat(seq(",", $.identifier)), ")")))),

    // `layout(location = 0, std140) uniform A { ... } a;`
    layout_specification: $ => seq("layout", $.layout_qualifiers),
    layout_qualifiers: $ => seq("(", $.qualifier, repeat(seq(",", $.qualifier)), ")"),
    qualifier: $ => choice("shared", $.identifier, seq($.identifier, "=", $.expression)),

    // `vec2[3] a`, `float[](1.0, 2.0)`, `float(a)`
    type_specifier: ($, original) => choice(original, $.array_type_specifier),
    array_type_specifier: $ =>
      prec.right(
        seq(
          field("type", choice($._type_identifier, $.primitive_type)),
          repeat1(seq("[", field("size", optional($.expression)), "]")),
        ),
      ),
    call_expression: ($, original) =>
      choice(
        original,
        prec(
          15,
          seq(field("function", choice($.array_type_specifier, $.primitive_type)), field("arguments", $.argument_list)),
        ),
      ),

    // `sample` is a word of the language only before a type
    expression: ($, original) => choice(original, alias("sample", $.identifier)),
    _declarator: ($, original) => choice(original, alias("sample", $.identifier)),

    declaration: ($, original) =>
      choice(
        original,
        // `layout(local_size_x = 1) in;`, `invariant gl_Position;`
        seq($._modifiers, optional(seq($.identifier, repeat(seq(",", $.identifier)))), ";"),
        // `precision highp float;`
        seq($._modifiers, field("type", $.primitive_type), ";"),
        // `uniform A { ... } a[2];`
        seq(
          $._modifiers,
          field("name", $._type_identifier),
          field("body", $.field_declaration_list),
          optional(field("declarator", choice($.identifier, $.array_declarator))),
          ";",
        ),
      ),
  },
}));
