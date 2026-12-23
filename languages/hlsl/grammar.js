// What the grammar leaves out: where a buffer is, the macros Unity writes its buffers with, and the
// samplers, techniques and passes of the effects of Direct3D 9. And that a function or a statement has as
// many attributes as it wants.
module.exports = grammar(upstream, {
  name: "hlsl",

  conflicts: ($, original) => original.concat([[$.hlsl_attribute, $.subscript_designator]]),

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

    // `: POSITION` and `: register(b0)`
    semantics: $ => prec.right(repeat1(seq(":", $.identifier, optional($.argument_list)))),

    function_definition: ($, original) => seq(repeat($.hlsl_attribute), original.members[1]),

    if_statement: ($, original) => seq(repeat($.hlsl_attribute), original.members[1]),

    for_statement: ($, original) => seq(repeat($.hlsl_attribute), original.members[1]),

    while_statement: ($, original) => seq(repeat($.hlsl_attribute), original),

    do_statement: ($, original) => seq(repeat($.hlsl_attribute), original),

    switch_statement: ($, original) => seq(repeat($.hlsl_attribute), original),

    // `sampler s = sampler_state { MipFilter = LINEAR; };`
    _expression_not_binary: ($, original) => choice(original, $.sampler_state, $.compile_expression),

    sampler_state: $ => seq("sampler_state", $.state_list),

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
          field("body", $.pass_list),
          optional(";"),
        ),
      ),

    pass_list: $ => seq("{", repeat($.pass_definition), "}"),

    pass_definition: $ =>
      seq(
        choice("pass", "Pass"),
        optional(field("name", $.identifier)),
        field("body", alias($._pass_body, $.state_list)),
        optional(";"),
      ),

    _pass_body: $ => seq("{", repeat(choice($.state_assignment, $.state_call)), "}"),

    state_call: $ => seq(field("function", $.identifier), $.argument_list, ";"),

    // `compile vs_2_0 vertex()`
    compile_expression: $ => seq("compile", field("profile", $.identifier), field("function", $.identifier), $.argument_list),
  },
});
