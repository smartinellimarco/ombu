const list = (rule, separator = ",") =>
  seq(rule, repeat(seq(separator, rule)), optional(separator));

module.exports = grammar(upstream, {
  name: "move",

  conflicts: ($, original) => original.concat([[$.apply_type], [$._module_identifier, $._function_identifier], [$.while_expression, $._expression_term], [$.quantifier_expression, $._reserved_identifier], [$._expression, $._binary_operand], [$.macro_module_access, $.name_expression], [$.name_expression, $.call_expression], [$.name_expression, $.pack_expression], [$.continue_expression], [$.break_expression], ]),

  rules: {
    // Of Sui and of Aptos, which also has specifications: https://aptos.dev/en/build/smart-contracts/prover
    source_file: $ =>
      repeat(choice($.module_definition, $.spec_module, $.script, $.address_block)),

    module_definition: $ =>
      seq(
        repeat($.annotation),
        "module",
        field("module_identity", choice($.module_identity, $._module_identifier)),
        choice(
          field("module_body", $.module_body),
          prec.right(seq(";", repeat($._module_item))),
        ),
      ),

    module_body: $ => seq("{", repeat($._module_item), "}"),

    spec_module: $ =>
      seq(
        repeat($.annotation),
        "spec",
        field("module_identity", $.module_identity),
        field("module_body", $.module_body),
      ),

    script: $ => seq(repeat($.annotation), "script", field("module_body", $.module_body)),

    address_block: $ =>
      seq(
        "address",
        field("address", choice($.num_literal, $._module_identifier)),
        "{",
        repeat($.module_definition),
        "}",
      ),

    _module_item: $ =>
      seq(
        repeat($.annotation),
        choice(
          $.use_declaration,
          $.friend_declaration,
          $.constant,
          $._function_item,
          $._struct_item,
          $._enum_item,
          $.spec_block,
        ),
      ),

    annotation: $ => seq("#[", list($.annotation_item), "]"),

    annotation_item: $ =>
      seq(
        field("name", $._annotation_name),
        optional(
          choice(
            seq("=", field("value", $._annotation_value)),
            seq("(", optional(list(choice($.annotation_item, $._literal_value))), ")"),
          ),
        ),
      ),

    _annotation_name: $ => prec.right(seq($.identifier, repeat(seq("::", $.identifier)))),
    _annotation_value: $ =>
      choice($._literal_value, $._annotation_name, seq($.num_literal, repeat1(seq("::", $.identifier)))),

    visibility_modifier: _ =>
      choice("public", "public(package)", "public(friend)", "package", "friend"),

    _function_modifiers: $ => repeat1(choice($.visibility_modifier, "entry", "inline")),

    native_function_definition: $ =>
      seq(
        optional($._function_modifiers),
        "native",
        optional($._function_modifiers),
        $._function_rest,
        ";",
      ),

    macro_function_definition: $ =>
      seq(optional($._function_modifiers), "macro", $._function_rest, field("body", $.block)),

    function_definition: $ =>
      seq(optional($._function_modifiers), $._function_rest, field("body", $.block)),

    _function_rest: $ =>
      seq(
        "fun",
        field("name", $._function_identifier),
        optional(field("type_parameters", $.type_parameters)),
        field("parameters", $.function_parameters),
        optional(field("return_type", $.ret_type)),
        optional($.acquires),
      ),

    acquires: $ => seq(choice("acquires", "reads", "writes", "pure"), list($.apply_type)),

    struct_definition: $ =>
      seq(
        optional($.visibility_modifier),
        $._struct_signature,
        choice(
          seq(
            field("struct_fields", $.datatype_fields),
            optional(field("postfix_ability_declarations", $.postfix_ability_decls)),
            optional(";"),
          ),
          ";",
        ),
      ),

    enum_definition: $ =>
      seq(
        optional($.visibility_modifier),
        $._enum_signature,
        field("enum_variants", $.enum_variants),
        optional(field("postfix_ability_declarations", $.postfix_ability_decls)),
      ),

    enum_variants: $ => seq("{", repeat(seq($.variant, optional(","))), "}"),

    // Specifications

    spec_block: $ =>
      seq(
        "spec",
        choice(
          seq(
            optional(field("target", $._spec_block_target)),
            field("body", $.spec_body),
            optional($.spec_proof),
          ),
          $._spec_function,
        ),
      ),

    _spec_block_target: $ =>
      choice(
        $.identifier,
        $.spec_block_target_fun,
        alias("module", $.spec_block_target_module),
        $.spec_block_target_schema,
      ),

    spec_block_target_fun: $ =>
      choice(
        seq(
          $._function_identifier,
          optional(field("type_parameters", $.type_parameters)),
          field("parameters", $.function_parameters),
          optional(field("return_type", $.ret_type)),
        ),
        seq($._function_identifier, field("type_parameters", $.type_parameters)),
      ),

    spec_body: $ => seq("{", repeat(choice($.use_declaration, $._spec_block_memeber)), "}"),

    _spec_block_memeber: $ =>
      choice(
        $.spec_invariant,
        $._spec_function,
        $.spec_condition,
        $.spec_include,
        $.spec_apply,
        $.spec_pragma,
        $.spec_variable,
        $.spec_let,
        $.spec_update,
        $.spec_axiom,
        $.spec_emits,
        $.spec_lemma,
      ),

    spec_lemma: $ =>
      seq(
        "lemma",
        field("target", $.spec_block_target_fun),
        field("body", $.spec_body),
        optional($.spec_proof),
      ),

    _spec_condition_kind: _ => choice("assert", "assume", "check", "decreases", "ensures", "succeeds_if"),

    spec_proof: $ => seq("proof", $.proof_body),
    proof_body: $ => seq("{", repeat($._proof_step), "}"),

    _proof_step: $ =>
      choice(
        $.spec_condition,
        $.spec_let,
        $.proof_apply,
        $.proof_split,
        $.proof_if,
        seq($.macro_call_expression, ";"),
        seq($.call_expression, ";"),
      ),

    proof_apply: $ =>
      seq(
        optional(seq("forall", $.quantifier_bindings, repeat($.quantifier_trigger))),
        "apply",
        $._expression,
        ";",
      ),

    proof_split: $ => seq(choice("split", "induct", "unfold", "witness"), $._expression, ";"),

    proof_if: $ =>
      prec.right(
        seq("if", "(", $._expression, ")", $.proof_body, optional(seq("else", choice($.proof_body, $.proof_if)))),
      ),

    spec_update: $ => seq("update", field("lhs", $._unary_expression), "=", field("rhs", $._expression), ";"),

    spec_axiom: $ =>
      seq(
        field("kind", alias("axiom", $.condition_kind)),
        optional(field("type_parameters", $.type_parameters)),
        optional(field("condition_properties", $.condition_properties)),
        field("expr", $._expression),
        ";",
      ),

    spec_emits: $ =>
      seq(
        field("kind", alias("emits", $.condition_kind)),
        optional(field("condition_properties", $.condition_properties)),
        field("expr", $._expression),
        "to",
        $._expression,
        optional(seq("if", $._expression)),
        ";",
      ),

    spec_invariant: $ =>
      seq(
        field("kind", alias("invariant", $.condition_kind)),
        optional(field("type_parameters", $.type_parameters)),
        optional(
          field("modifier", alias(choice("update", "pack", "unpack", "module"), $.invariant_modifier)),
        ),
        optional(field("condition_properties", $.condition_properties)),
        field("expr", $._expression),
        ";",
      ),

    spec_property: $ =>
      seq($.identifier, optional(seq("=", choice($._literal_value, $._annotation_name)))),

    spec_variable: $ =>
      seq(
        optional(choice("global", "local")),
        field("name", $.identifier),
        optional(field("type_parameters", $.type_parameters)),
        ":",
        field("type", $._type),
        optional(seq("=", $._expression)),
        ";",
      ),

    native_spec_function: $ => seq("native", "fun", $._spec_function_signature, ";"),

    _spec_function_signature: $ =>
      seq(
        field("name", $._function_identifier),
        optional(field("type_parameters", $.type_parameters)),
        field("parameters", $.function_parameters),
        optional(field("return_type", $.ret_type)),
      ),

    // Types

    primitive_type: _ =>
      choice(
        "u8", "u16", "u32", "u64", "u128", "u256", "i8", "i16", "i32", "i64", "i128", "i256", "bool",
        "address", "signer", "bytearray", "num", "range",
      ),

    function_type: $ =>
      prec.right(
        seq(
          field("param_types", $.function_type_parameters),
          optional(seq(optional("->"), field("return_type", $._type))),
          optional(seq("has", list($.ability, "+"))),
        ),
      ),

    function_type_parameters: $ => choice(seq("|", optional(list($._type)), "|"), "||"),

    ability_decls: $ => seq("has", optional(list($.ability))),

    // Expressions

    block: $ =>
      seq(
        "{",
        repeat(choice($.use_declaration, $.block_item, $._block_like, ";")),
        optional($._expression),
        "}",
      ),

    // What ends in a block can do with no `;`
    _block_like: $ =>
      prec(
        1,
        choice(
          $.while_expression,
          $.for_expression,
          $.loop_expression,
          $.match_expression,
          $.if_expression,
          $.spec_block,
        ),
      ),

    _expression: ($, original) => choice(original, $.for_expression, $.choose_expression, $.as_expression, $.is_expression),

    as_expression: $ => prec.left(13, seq(field("expr", $._expression), "as", field("ty", $._type))),
    return_expression: $ =>
      prec.right(
        seq("return", optional(field("label", $.label)), optional(field("return", $._expression))),
      ),

    abort_expression: $ => prec.right(seq("abort", optional(field("abort", $._expression)))),

    is_expression: $ => prec.left(5, seq(field("expr", $._expression), "is", list($._type, "|"))),

    for_expression: $ =>
      prec.right(
        seq(
          "for",
          "(",
          field("name", $._variable_identifier),
          "in",
          field("range", $._expression),
          optional($.spec_block),
          ")",
          field("body", $._expression),
        ),
      ),

    while_expression: $ =>
      prec.right(
        seq(
          "while",
          "(",
          optional($.spec_block),
          field("eb", $._expression),
          ")",
          field("body", $._expression),
          optional($.spec_block),
        ),
      ),

    choose_expression: $ =>
      prec.right(seq("choose", optional("min"), $.quantifier_binding, "where", $._expression)),

    quantifier_expression: $ =>
      prec.right(
        seq(
          choice($._forall, $._exists),
          $.quantifier_bindings,
          repeat($.quantifier_trigger),
          optional(seq("where", $._expression)),
          ":",
          $._expression,
        ),
      ),

    quantifier_trigger: $ => seq("{", list($._expression), "}"),

    lambda_expression: $ =>
      prec.right(
        seq(
          optional(choice("move", "copy")),
          field("bindings", $.lambda_bindings),
          optional(seq("->", $._type)),
          field("expr", $._expression),
          optional(seq("has", list($.ability, "+"))),
        ),
      ),

    lambda_bindings: $ =>
      choice(seq("|", optional(list(seq($._bind, optional(seq(":", $._type))))), "|"), "||"),

    match_expression: $ =>
      seq("match", "(", field("match_scrutiny", $._expression), ")", $._match_body),

    _match_body: $ => seq("{", repeat(seq($.match_arm, optional(","))), "}"),

    match_arm: $ =>
      seq(
        $._pattern,
        repeat(seq("|", $._pattern)),
        optional(seq("if", field("arm_guard", $._expression))),
        "=>",
        $._expression,
      ),

    _pattern: $ => choice($.bind_list, $._literal_value),

    assign_expression: $ =>
      prec.right(
        1,
        seq(
          field("lhs", $._unary_expression),
          field(
            "operator",
            choice("=", "+=", "-=", "*=", "/=", "%=", "<<=", ">>=", "|=", "&=", "^="),
          ),
          field("rhs", $._expression),
        ),
      ),

    binary_expression: ($, original) =>
      choice(
        original,
        prec.left(
          2,
          seq(
            field("lhs", $._binary_operand),
            field("operator", alias("<==>", $.binary_operator)),
            field("rhs", $._binary_operand),
          ),
        ),
      ),

    unary_op: _ => choice("!", "-"),

    _expression_term: ($, original) => choice(original, $.apply_expression),

    // `x.f<T>(a)` and `(self.f)(a)`
    apply_expression: $ =>
      prec.left(
        15,
        seq(field("expr", choice($.expression_list, $.index_expression)), field("args", $.arg_list)),
      ),

    dot_expression: $ =>
      prec.left(
        14,
        seq(
          field("expr", $._expression_term),
          ".",
          field("access", choice($._expression_term, $.method_call)),
        ),
      ),

    method_call: $ =>
      seq(
        field("access", $._function_identifier),
        "::",
        field("type_arguments", $.type_arguments),
        field("args", $.arg_list),
      ),

    index_expression: $ =>
      prec.left(15, seq(field("expr", $._expression_term), "[", list(field("idx", $._expression)), "]")),

    byte_string_literal: _ => /b?"(\\.|[^\\"])*"/,
    identifier: _ => /[a-zA-Z_][0-9a-zA-Z_]*|`[a-zA-Z_][0-9a-zA-Z_]*`/,

    address_literal: _ => /@(0x[a-fA-F0-9_]+|[0-9]+|[a-zA-Z_]\w*)/,
    num_literal: _ => /(0x[a-fA-F0-9_]+|[0-9][0-9_]*)([ui](8|16|32|64|128|256))?/,

    vector_literal: $ =>
      seq(
        choice("vector[", seq(alias($._typed_vector, $.type_arguments), "[")),
        optional(list($._expression)),
        "]",
      ),

    _typed_vector: $ => seq("vector<", $._type, ">"),

    _binary_operand: ($, original) => choice(original, $.if_expression),

    bind_field: ($, original) => choice(original, ".."),
  },
});
