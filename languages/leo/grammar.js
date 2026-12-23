// https://docs.leo-lang.org/language/overview
const separated = rule => seq(rule, repeat(seq(",", rule)));
const list = rule => optional(seq(separated(rule), optional(",")));

const PRECEDENCE = {
  conditional: 1,
  or: 2,
  and: 3,
  equality: 4,
  comparison: 5,
  bitwise_or: 6,
  bitwise_xor: 7,
  bitwise_and: 8,
  shift: 9,
  sum: 10,
  product: 11,
  power: 12,
  cast: 13,
  unary: 14,
  postfix: 15,
};

module.exports = grammar({
  name: "leo",

  extras: $ => [/\s/, $.line_comment, $.block_comment],

  word: $ => $.identifier,

  conflicts: $ => [
    // if a { }: the block is of the `if`, but Point { } is a value
    [$._expression, $.struct_expression],
    // a::b::c: the last name is the type, the others where it is
    [$._path, $._path_type, $.generic_type],
    [$._path, $.generic_type],
    [$._scoped_type_identifier, $.scoped_identifier],
  ],

  rules: {
    source_file: $ => repeat(choice($.import_declaration, $.program_declaration, $._item)),

    import_declaration: $ => seq("import", field("name", $.program_id), ";"),

    program_declaration: $ =>
      seq("program", field("name", $.program_id), optional($.interface_list), field("body", $.program_body)),

    program_body: $ => seq("{", repeat($._item), "}"),

    interface_list: $ => seq(":", $._path_type, repeat(seq("+", $._path_type))),

    _item: $ =>
      choice(
        $.constant_declaration,
        $.constructor_declaration,
        $.function_declaration,
        $.interface_declaration,
        $.mapping_declaration,
        $.record_declaration,
        $.storage_declaration,
        $.struct_declaration,
      ),

    annotation: $ => seq("@", field("name", $.identifier), optional($.annotation_arguments)),

    annotation_arguments: $ => seq("(", list($.annotation_argument), ")"),

    annotation_argument: $ => seq(field("name", $.identifier), "=", field("value", $.string)),

    struct_declaration: $ =>
      seq(
        repeat($.annotation),
        optional("export"),
        "struct",
        field("name", $.identifier),
        optional($.constant_parameters),
        field("body", $.field_list),
      ),

    record_declaration: $ =>
      seq(
        repeat($.annotation),
        optional("export"),
        "record",
        field("name", $.identifier),
        optional($.constant_parameters),
        choice(";", field("body", $.field_list)),
      ),

    // `..` stands for the fields an interface doesn't name
    field_list: $ => seq("{", list($.field_declaration), optional(".."), "}"),

    field_declaration: $ => seq(optional($.visibility), field("name", $.identifier), ":", field("type", $._type)),

    mapping_declaration: $ =>
      seq(
        repeat($.annotation),
        "mapping",
        field("name", $.identifier),
        ":",
        field("key", $._type),
        "=>",
        field("value", $._type),
        ";",
      ),

    storage_declaration: $ =>
      seq(repeat($.annotation), "storage", field("name", $.identifier), ":", field("type", $._type), ";"),

    constant_declaration: $ =>
      seq(
        optional("export"),
        "const",
        field("name", $.identifier),
        optional(seq(":", field("type", $._type))),
        "=",
        field("value", $._expression),
        ";",
      ),

    interface_declaration: $ =>
      seq(
        repeat($.annotation),
        optional("export"),
        "interface",
        field("name", $.identifier),
        optional($.interface_list),
        field("body", $.interface_body),
      ),

    interface_body: $ => seq("{", repeat($._item), "}"),

    function_declaration: $ =>
      seq(
        repeat($.annotation),
        optional("export"),
        repeat(choice("async", "final", "view")),
        choice("fn", "function", "inline", "script", "transition"),
        field("name", $.identifier),
        optional($.constant_parameters),
        field("parameters", $.parameter_list),
        optional(seq("->", field("return_type", $._return_type))),
        choice(";", field("body", $.block)),
      ),

    constructor_declaration: $ =>
      seq(
        repeat($.annotation),
        optional("async"),
        "constructor",
        field("parameters", $.parameter_list),
        field("body", $.block),
      ),

    constant_parameters: $ =>
      seq("::", choice(seq("[", list($.constant_parameter), "]"), seq("<", list($.constant_parameter), ">"))),

    constant_parameter: $ => seq(field("name", $.identifier), ":", field("type", $._type)),

    parameter_list: $ => seq("(", list($.parameter), ")"),

    parameter: $ => seq(optional($.visibility), field("name", $.identifier), ":", field("type", $._type)),

    visibility: _ => choice("constant", "private", "public"),

    _return_type: $ => seq(optional($.visibility), $._type),

    // Types
    _type: $ =>
      choice(
        $._path_type,
        $.array_type,
        $.dynamic_type,
        $.final_type,
        $.mapping_type,
        $.optional_type,
        $.primitive_type,
        $.tuple_type,
      ),

    primitive_type: _ =>
      choice(
        "address",
        "bool",
        "field",
        "group",
        "i128",
        "i16",
        "i32",
        "i64",
        "i8",
        "identifier",
        "scalar",
        "signature",
        "string",
        "u128",
        "u16",
        "u32",
        "u64",
        "u8",
      ),

    _path_type: $ =>
      choice(
        alias($.identifier, $.type_identifier),
        alias($._scoped_type_identifier, $.scoped_type_identifier),
        $.generic_type,
      ),

    _scoped_type_identifier: $ =>
      seq(field("path", $._path), "::", field("name", alias($.identifier, $.type_identifier))),

    generic_type: $ =>
      seq(
        field(
          "type",
          choice(
            alias($.identifier, $.type_identifier),
            alias($._scoped_type_identifier, $.scoped_type_identifier),
          ),
        ),
        "::",
        $.constant_arguments,
      ),

    optional_type: $ => seq($._type, "?"),

    // The words are only in what a function returns
    tuple_type: $ => seq("(", list(seq(optional($.visibility), $._type)), ")"),

    array_type: $ => seq("[", field("element", $._type), optional(seq(";", field("length", $._expression))), "]"),

    mapping_type: $ => prec.right(seq("mapping", $._type, "=>", $._type)),

    dynamic_type: _ => seq("dyn", "record"),

    final_type: $ => seq(choice("Final", "Future"), optional(seq("<", $.function_type, ">"))),

    function_type: $ =>
      seq(choice("Fn", "fn"), "(", list(seq(optional($.visibility), $._type)), ")", optional(seq("->", $._type))),

    // Statements
    block: $ => seq("{", repeat($._statement), "}"),

    _statement: $ =>
      choice(
        $.assignment_statement,
        $.block,
        $.constant_declaration,
        $.expression_statement,
        $.for_statement,
        $.if_statement,
        $.let_statement,
        $.return_statement,
      ),

    let_statement: $ =>
      seq(
        "let",
        field("pattern", $._pattern),
        optional(seq(":", field("type", $._type))),
        "=",
        field("value", $._expression),
        ";",
      ),

    _pattern: $ => choice($.identifier, $.tuple_pattern, "_"),

    tuple_pattern: $ => seq("(", list($._pattern), ")"),

    return_statement: $ => seq("return", optional($._expression), ";"),

    expression_statement: $ => seq($._expression, ";"),

    assignment_statement: $ =>
      seq(
        field("left", $._expression),
        choice("%=", "&&=", "&=", "**=", "*=", "+=", "-=", "/=", "<<=", "=", ">>=", "^=", "|=", "||="),
        field("right", $._expression),
        ";",
      ),

    if_statement: $ =>
      seq(
        "if",
        field("condition", $._expression),
        field("consequence", $.block),
        optional(seq("else", field("alternative", choice($.block, $.if_statement)))),
      ),

    for_statement: $ =>
      seq(
        "for",
        field("name", choice($.identifier, "_")),
        optional(seq(":", field("type", $._type))),
        "in",
        field("start", $._expression),
        choice("..", "..="),
        field("end", $._expression),
        field("body", $.block),
      ),

    // Expressions
    _expression: $ =>
      choice(
        $._path,
        $.address,
        $.array_expression,
        $.binary_expression,
        $.boolean,
        $.call_expression,
        $.cast_expression,
        $.conditional_expression,
        $.dynamic_expression,
        $.final_expression,
        $.identifier_literal,
        $.index_expression,
        $.integer,
        $.member_expression,
        $.none,
        $.parenthesized_expression,
        $.repeat_expression,
        $.self,
        $.string,
        $.struct_expression,
        $.tuple_expression,
        $.unary_expression,
      ),

    _path: $ => choice($.generic_path, $.identifier, $.program_id, $.scoped_identifier),

    scoped_identifier: $ => seq(field("path", choice($._path, $.primitive_type)), "::", field("name", $.identifier)),

    generic_path: $ => seq(field("path", $._path), "::", $.constant_arguments),

    constant_arguments: $ =>
      choice(seq("[", list($._constant_argument), "]"), seq("<", list(choice($.identifier, $.integer)), ">")),

    _constant_argument: $ => choice($._expression, $._plain_type, seq($.visibility, $._type)),

    // The types that can't be taken for a value
    _plain_type: $ =>
      choice(
        $.dynamic_type,
        $.final_type,
        $.primitive_type,
        alias($._plain_array_type, $.array_type),
        alias($._plain_tuple_type, $.tuple_type),
      ),

    _plain_array_type: $ =>
      seq("[", field("element", $._plain_type), optional(seq(";", field("length", $._expression))), "]"),

    _plain_tuple_type: $ => seq("(", $._plain_type, repeat(seq(",", $._type)), optional(","), ")"),

    parenthesized_expression: $ => seq("(", $._expression, ")"),

    tuple_expression: $ =>
      seq("(", optional(seq($._expression, ",", list($._expression))), ")"),

    array_expression: $ => seq("[", list($._expression), "]"),

    repeat_expression: $ => seq("[", field("value", $._expression), ";", field("length", $._expression), "]"),

    struct_expression: $ => seq(field("name", $._path), field("body", $.field_initializer_list)),

    field_initializer_list: $ =>
      seq("{", list(choice($.base_initializer, $.field_initializer, $.shorthand_initializer)), "}"),

    field_initializer: $ => seq(field("name", $.identifier), ":", field("value", $._expression)),

    shorthand_initializer: $ => $.identifier,

    base_initializer: $ => seq("..", $._expression),

    final_expression: $ => seq(choice("async", "final"), field("body", $.block)),

    member_expression: $ =>
      prec(
        PRECEDENCE.postfix,
        seq(field("object", $._expression), ".", field("name", choice(alias($.identifier, $.field_identifier), $.integer))),
      ),

    index_expression: $ =>
      prec(PRECEDENCE.postfix, seq(field("object", $._expression), "[", field("index", $._expression), "]")),

    // target@(program, network)::name
    dynamic_expression: $ =>
      prec(
        PRECEDENCE.postfix,
        seq(
          field("interface", $._expression),
          "@",
          field("target", $.argument_list),
          "::",
          field("name", $.identifier),
        ),
      ),

    call_expression: $ =>
      prec(PRECEDENCE.postfix, seq(field("function", $._expression), field("arguments", $.argument_list))),

    argument_list: $ => seq("(", list($._expression), ")"),

    unary_expression: $ => prec(PRECEDENCE.unary, seq(choice("!", "-"), $._expression)),

    cast_expression: $ =>
      prec.left(PRECEDENCE.cast, seq(field("value", $._expression), "as", field("type", $._cast_type))),

    _cast_type: $ => choice($.primitive_type, $.dynamic_type),

    conditional_expression: $ =>
      prec.right(
        PRECEDENCE.conditional,
        seq(
          field("condition", $._expression),
          "?",
          field("consequence", $._expression),
          ":",
          field("alternative", $._expression),
        ),
      ),

    binary_expression: $ =>
      choice(
        ...[
          ["or", "||"],
          ["and", "&&"],
          ["equality", choice("!=", "==")],
          ["comparison", choice("<", "<=", ">", ">=")],
          ["bitwise_or", "|"],
          ["bitwise_xor", "^"],
          ["bitwise_and", "&"],
          ["shift", choice("<<", ">>")],
          ["sum", choice("+", "-")],
          ["product", choice("%", "*", "/")],
        ].map(([level, operator]) =>
          prec.left(PRECEDENCE[level], seq($._expression, field("operator", operator), $._expression)),
        ),
        prec.right(PRECEDENCE.power, seq($._expression, field("operator", "**"), $._expression)),
      ),

    // Words
    self: _ => "self",

    none: _ => "none",

    boolean: _ => choice("false", "true"),

    integer: _ => /[0-9][0-9A-Za-z_]*/,

    address: _ => /aleo1[a-z0-9]+/,

    string: _ => /"[^"]*"/,

    identifier_literal: _ => /'[A-Za-z_][A-Za-z0-9_]*'/,

    program_id: _ => /[A-Za-z_][A-Za-z0-9_]*\.aleo/,

    identifier: _ => /[A-Za-z_][A-Za-z0-9_]*/,

    line_comment: _ => /\/\/[^\r\n]*/,

    block_comment: _ => /\/\*[^*]*\*+([^/*][^*]*\*+)*\//,
  },
});
