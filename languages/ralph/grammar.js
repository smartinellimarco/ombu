// https://docs.alephium.org/ralph
const separated = rule => seq(rule, repeat(seq(",", rule)));
const list = rule => optional(separated(rule));

const PRECEDENCE = {
  or: 1,
  and: 2,
  comparison: 3,
  bitwise_or: 4,
  bitwise_xor: 5,
  bitwise_and: 6,
  shift: 7,
  sum: 8,
  product: 9,
  power: 10,
  unary: 11,
  postfix: 12,
};

module.exports = grammar({
  name: "ralph",

  extras: $ => [/\s/, $.comment],

  word: $ => $.identifier,

  conflicts: $ => [
    // if value == Point { }: the block is of the `if`
    [$._expression, $.struct_expression],
    // if ok { }: a call can have what it approves before its arguments
    [$._expression, $.call_expression],
    // The last call of a block can be its value
    [$._expression, $._statement],
    // if (a) [b] else [c]
    [$._expression, $.if_expression],
  ],

  rules: {
    source_file: $ =>
      repeat(
        choice(
          $.asset_script_declaration,
          $.constant_declaration,
          $.contract_declaration,
          $.enum_declaration,
          $.import_statement,
          $.interface_declaration,
          $.script_declaration,
          $.struct_declaration,
        ),
      ),

    import_statement: $ => seq("import", field("path", alias(/"[^"\n]*"/, $.string))),

    // Definitions
    contract_declaration: $ =>
      seq(
        repeat($.annotation),
        optional("Abstract"),
        "Contract",
        field("name", $.type_identifier),
        optional(field("parameters", $.parameter_list)),
        optional($.extends_clause),
        optional($.implements_clause),
        field("body", $.contract_body),
      ),

    extends_clause: $ =>
      seq(choice("embeds", "extends"), separated(seq($.type_identifier, optional($.parent_arguments)))),

    parent_arguments: $ => seq("(", list($.identifier), ")"),

    implements_clause: $ => seq("implements", separated($.type_identifier)),

    contract_body: $ => seq("{", repeat($._member), "}"),

    _member: $ =>
      choice(
        $.constant_declaration,
        $.enum_declaration,
        $.event_declaration,
        $.function_declaration,
        $.mapping_declaration,
        $.struct_declaration,
        $.test_declaration,
      ),

    interface_declaration: $ =>
      seq(
        repeat($.annotation),
        "Interface",
        field("name", $.type_identifier),
        optional($.extends_clause),
        field("body", alias($.contract_body, $.interface_body)),
      ),

    asset_script_declaration: $ =>
      seq(
        repeat($.annotation),
        "AssetScript",
        field("name", $.type_identifier),
        optional(field("parameters", $.parameter_list)),
        field("body", $.contract_body),
      ),

    script_declaration: $ =>
      seq(
        repeat($.annotation),
        "TxScript",
        field("name", $.type_identifier),
        optional(field("parameters", $.parameter_list)),
        field("body", $.script_body),
      ),

    script_body: $ => seq("{", repeat($._statement), repeat($.function_declaration), "}"),

    struct_declaration: $ => seq("struct", field("name", $.type_identifier), field("body", $.field_list)),

    field_list: $ => seq("{", list($.field_declaration), optional(","), "}"),

    field_declaration: $ => seq(optional("mut"), field("name", $.identifier), ":", field("type", $._type)),

    enum_declaration: $ => seq("enum", field("name", $.type_identifier), field("body", $.enum_body)),

    enum_body: $ => seq("{", repeat($.enum_member), "}"),

    enum_member: $ => seq(field("name", $.type_identifier), optional(seq("=", field("value", $._constant)))),

    event_declaration: $ =>
      seq("event", field("name", $.type_identifier), field("parameters", $.parameter_list)),

    mapping_declaration: $ =>
      seq("mapping", "[", field("key", $._type), ",", field("value", $._type), "]", field("name", $.identifier)),

    constant_declaration: $ =>
      seq("const", field("name", $.type_identifier), "=", field("value", $._expression)),

    function_declaration: $ =>
      seq(
        repeat($.annotation),
        optional("pub"),
        "fn",
        field("name", choice($.builtin_identifier, $.identifier)),
        field("parameters", $.parameter_list),
        "->",
        field("return_type", $._type),
        optional(field("body", $.block)),
      ),

    parameter_list: $ => seq("(", list($.parameter), optional(","), ")"),

    parameter: $ =>
      seq(
        optional($.annotation),
        optional("mut"),
        field("name", $.identifier),
        ":",
        field("type", $._type),
      ),

    annotation: $ => seq("@", field("name", $.identifier), optional($.annotation_arguments)),

    annotation_arguments: $ => seq("(", separated($.annotation_argument), optional(","), ")"),

    annotation_argument: $ => seq(field("name", $.identifier), "=", field("value", $._expression)),

    // test "name" with blockTimeStamp = 1 before Token(1) { }
    test_declaration: $ =>
      seq("test", field("name", alias(/"[^"]*"/, $.string)), optional($.test_settings), repeat1($.test_case)),

    test_settings: $ => seq("with", separated($.annotation_argument)),

    test_case: $ =>
      seq(
        optional($.before_clause),
        optional($.after_clause),
        optional(seq("approve", $.approved_assets)),
        field("body", $.block),
      ),

    before_clause: $ => seq("before", repeat1(seq($.contract_state, optional(",")))),

    after_clause: $ => seq("after", repeat1(seq($.contract_state, optional(",")))),

    contract_state: $ =>
      seq(
        field("name", $.type_identifier),
        optional(alias($._state_assets, $.approved_assets)),
        $.argument_list,
        optional(seq("@", field("address", $.identifier))),
      ),

    _state_assets: $ => seq("{", separated($.token_amount), "}"),

    // Types
    _type: $ => choice($.array_type, $.tuple_type, $.type_identifier),

    array_type: $ => seq("[", field("element", $._type), ";", field("length", $._expression), "]"),

    tuple_type: $ => seq("(", list($._type), ")"),

    // Statements
    block: $ => seq("{", repeat($._statement), "}"),

    _statement: $ =>
      choice(
        $.assignment_statement,
        $.call_expression,
        $.debug_statement,
        $.emit_statement,
        $.for_statement,
        $.if_statement,
        $.let_statement,
        $.return_statement,
        $.while_statement,
      ),

    let_statement: $ =>
      seq(
        "let",
        field("pattern", choice($._variable, $.struct_pattern, $.tuple_pattern)),
        "=",
        field("value", $._expression),
      ),

    _variable: $ => choice($.variable, "_"),

    variable: $ => seq(optional("mut"), field("name", $.identifier)),

    tuple_pattern: $ => seq("(", separated($._variable), ")"),

    struct_pattern: $ => seq(field("type", $.type_identifier), "{", list($.field_pattern), "}"),

    field_pattern: $ =>
      seq(optional("mut"), field("name", $.identifier), optional(seq(":", field("alias", $.identifier)))),

    assignment_statement: $ =>
      seq(
        field("left", separated(choice($.identifier, $.index_expression, $.member_expression))),
        choice("*=", "+=", "-=", "/=", "="),
        field("right", $._expression),
      ),

    return_statement: $ => prec.right(seq("return", optional(separated($._expression)))),

    if_statement: $ =>
      seq(
        "if",
        field("condition", $._expression),
        field("consequence", $.block),
        optional(seq("else", field("alternative", choice($.block, $.if_statement)))),
      ),

    while_statement: $ => seq("while", field("condition", $.parenthesized_expression), field("body", $.block)),

    for_statement: $ =>
      seq(
        "for",
        "(",
        field("initializer", optional($._statement)),
        ";",
        field("condition", $._expression),
        ";",
        field("update", optional($._statement)),
        ")",
        field("body", $.block),
      ),

    emit_statement: $ => seq("emit", field("event", $.type_identifier), $.argument_list),

    debug_statement: $ => seq("emit", field("event", alias("Debug", $.type_identifier)), "(", $.template_string, ")"),

    template_string: $ =>
      seq(
        "`",
        repeat(choice(token.immediate(prec(1, /[^$`]+/)), $.escape_sequence, $.interpolation)),
        token.immediate("`"),
      ),

    escape_sequence: _ => token.immediate(/\$[$`]/),

    interpolation: $ => seq(token.immediate("${"), $._expression, "}"),

    // Expressions
    _expression: $ =>
      choice(
        $._constant,
        $.array_expression,
        $.binary_expression,
        $.call_expression,
        $.identifier,
        $.if_expression,
        $.index_expression,
        $.member_expression,
        $.parenthesized_expression,
        $.repeat_expression,
        $.struct_expression,
        $.tuple_expression,
        $.type_identifier,
        $.unary_expression,
      ),

    _constant: $ => choice($.address, $.amount, $.boolean, $.byte_vector, $.byte_string, $.number),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    tuple_expression: $ => seq("(", optional(seq($._expression, ",", separated($._expression))), ")"),

    array_expression: $ => seq("[", separated($._expression), "]"),

    repeat_expression: $ => seq("[", field("value", $._expression), ";", field("length", $._expression), "]"),

    struct_expression: $ => seq(field("name", $.type_identifier), field("body", $.field_initializer_list)),

    field_initializer_list: $ => seq("{", list($.field_initializer), "}"),

    field_initializer: $ => seq(field("name", $.identifier), optional(seq(":", field("value", $._expression)))),

    member_expression: $ =>
      prec(
        PRECEDENCE.postfix,
        seq(
          field("object", $._expression),
          ".",
          field(
            "name",
            choice(
              $.builtin_identifier,
              $.type_identifier,
              alias($.identifier, $.field_identifier),
              alias(/_[0-9]+/, $.field_identifier),
            ),
          ),
        ),
      ),

    index_expression: $ =>
      prec(PRECEDENCE.postfix, seq(field("object", $._expression), "[", field("index", $._expression), "]")),

    call_expression: $ =>
      prec(
        PRECEDENCE.postfix,
        seq(
          field("function", choice($.builtin_identifier, $.identifier, $.member_expression, $.type_identifier)),
          optional($.approved_assets),
          field("arguments", $.argument_list),
        ),
      ),

    argument_list: $ => seq("(", list($._expression), ")"),

    // {payer -> ALPH: 1 alph, tokenId: 2; other -> ALPH: 1 alph}
    approved_assets: $ => seq("{", $.approval, repeat(seq(";", $.approval)), optional(";"), "}"),

    approval: $ => seq(field("address", $._expression), "->", separated($.token_amount)),

    token_amount: $ => seq(field("token", $._expression), ":", field("amount", $._expression)),

    unary_expression: $ => prec(PRECEDENCE.unary, seq(choice("!", "-"), $._expression)),

    binary_expression: $ =>
      choice(
        ...[
          ["or", "||"],
          ["and", "&&"],
          ["comparison", choice("!=", "<", "<=", "==", ">", ">=")],
          ["bitwise_or", "|"],
          ["bitwise_xor", "^"],
          ["bitwise_and", "&"],
          ["shift", choice("<<", ">>")],
          ["sum", choice("+", "++", "-", "|+|", "|-|", "⊕", "⊖")],
          ["product", choice("%", "*", "/", "\\", "|*|", "⊗")],
          ["power", choice("**", "|**|")],
        ].map(([level, operator]) =>
          prec.left(PRECEDENCE[level], seq($._expression, field("operator", operator), $._expression)),
        ),
      ),

    if_expression: $ =>
      prec.right(
        seq(
          "if",
          choice(
            seq(field("condition", $._expression), field("consequence", alias($._value_block, $.block))),
            seq(field("condition", $.parenthesized_expression), field("consequence", $._expression)),
          ),
          "else",
          field("alternative", choice(alias($._value_block, $.block), $._expression)),
        ),
      ),

    _value_block: $ => seq("{", repeat($._statement), $._expression, "}"),

    // Words
    boolean: _ => choice("false", "true"),

    number: _ => token(seq(choice(/0x[0-9a-fA-F]+/, /[0-9][0-9_]*(\.[0-9_]+)?(e-?[0-9]+)?/), optional(/[iu]/))),

    amount: $ => seq($.number, "alph"),

    byte_vector: _ => /#[0-9A-Za-z]*/,

    byte_string: _ => /b`[^`]*`/,

    address: _ => /@[0-9A-Za-z]+(:[0-9]+)?/,

    builtin_identifier: $ => seq($.identifier, token.immediate("!")),

    identifier: _ => /[a-z][A-Za-z0-9_]*/,

    type_identifier: _ => /[A-Z][A-Za-z0-9_]*/,

    comment: _ => /\/\/[^\n]*/,
  },
});
