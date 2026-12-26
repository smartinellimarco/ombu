// https://github.com/tact-lang/tact/blob/main/src/grammar/grammar.peggy

// A name with a capital is a name too: `let B: Int = A;`
const name = $ => choice($.identifier, alias($._type_identifier, $.identifier));

const asm = $ => seq("{", repeat($.asm_expression), optional($.asm_argument_list), "}");

module.exports = grammar(upstream, {
  name: "tact",

  conflicts: ($, original) => original.concat([
    [$._expression, $.instance_expression],
    [$.if_statement, $.parenthesized_expression],
    [$.value_expression, $.instance_expression],
  ]),

  rules: {
    let_statement: $ =>
      seq(
        "let",
        field("name", name($)),
        optional(seq(":", field("type", $._type), field("tlb", repeat($.tlb_serialization)))),
        "=",
        field("value", $._expression),
      ),

    // if a { }
    if_statement: $ =>
      seq(
        "if",
        choice(prec.dynamic(1, seq("(", field("condition", $._expression), ")")), field("condition", $._expression)),
        field("consequence", $.block_statement),
        field("alternative", optional($.else_clause)),
      ),

    // What Fift reads: { INC } : inc 41 inc
    asm_function_body: $ => asm($),
    asm_block: $ => asm($),
    _asm_primitive: ($, original) => choice(original, $.asm_block),
    asm_expression: $ =>
      seq(field("arguments", optional($.asm_argument_list)), field("name", choice($.tvm_instruction, $.asm_word))),
    asm_word: _ => token(prec(-1, /[^\s{}"]+/)),
  },
});
