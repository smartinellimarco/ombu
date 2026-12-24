// https://docs.vlang.io, and https://github.com/vlang/v/blob/master/vlib/v/parser/parser.v
const PREC = {
  or: 1,
  and: 2,
  compare: 3,
  sum: 4,
  product: 5,
  power: 6,
  unary: 7,
  postfix: 8,
};

const OPERATORS = [
  [PREC.or, ["||"]],
  [PREC.and, ["&&"]],
  [PREC.compare, ["==", "!=", "<", "<=", ">", ">="]],
  [PREC.sum, ["+", "-", "|", "^"]],
  [PREC.product, ["*", "/", "%", "&", "<<", ">>", ">>>"]],
  [PREC.power, ["**"]],
];

const ASSIGNMENTS = [
  "=", "+=", "-=", "*=", "**=", "/=", "%=", "&=", "&&=", "|=", "||=", "^=", "<<=", ">>=", ">>>=",
];

const METHODS = ["+", "-", "*", "**", "/", "%", "<", ">", "==", "!=", "<=", ">=", "&", "|", "^", "<<", ">>"];

const TYPES = [
  "any", "bool", "byte", "byteptr", "char", "charptr", "f32", "f64", "i8", "i16", "i32", "i64", "i128", "int", "isize",
  "rune", "string", "u8", "u16", "u32", "u64", "u128", "uint", "usize", "voidptr",
];

const SQL = [
  "asc", "by", "count", "create", "delete", "desc", "distinct", "drop", "dynamic", "from", "full", "group", "inner",
  "insert", "into", "join", "left", "like", "limit", "offset", "on", "order", "right", "select", "set", "table", "update",
  "upsert", "where",
];

const list = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

// What goes one to a line, or with a sign between
const lines = ($, rule, ...signs) => {
  const end = choice($._newline, ...signs);

  return seq(list(rule, end), optional(end));
};

const string = ($, open, quote, text) =>
  seq(
    open,
    repeat(
      choice(alias(token.immediate(prec(1, text)), $.string_content), "$", $.escape_sequence, $.string_interpolation),
    ),
    token.immediate(quote),
  );

// The names that are also words of the language
const as_name = ($, node, ...words) => alias(choice(...words), $[node]);

const WORDS = ["map", "module", "select", "sql", "thread", "type", "typeof"];

const FIELDS = [
  ...WORDS, "as", "asm", "assert", "atomic", "break", "chan", "const", "continue", "defer", "else", "enum", "false",
  "fn", "for", "go", "goto", "if", "implements", "import", "in", "interface", "is", "lock", "match", "nil", "none", "or",
  "return", "rlock", "shared", "spawn", "static", "struct", "true", "union", "unsafe",
];

const comment = inside =>
  seq("/*", repeat(choice(/[^*\/]/, /\*+[^*\/]/, /\/[^*]/, inside)), /\*+\//);

// The brace of `a{`, with no blank before
const attached = alias(token.immediate(prec(1, "{")), "{");
const open = choice("{", attached);

module.exports = grammar({
  name: "v",

  extras: $ => [/\s/, $.line_comment, $.block_comment],

  externals: $ => [
    $._newline,
    $._body_newline,
    $._contract_newline,
    $._not_in,
    $._not_is,
    $._attribute_open,
    $._field_attribute_open,
  ],

  word: $ => $.identifier,

  inline: $ => [$._name, $._field, $._field_name, $._type_name, $._capital_name, $._member, $._param_name, $._attribute_word],

  supertypes: $ => [$._declaration, $._expression, $._statement, $._type],

  conflicts: $ => [
    // mut static a is b
    [$.mutable_expression],

    // if a == B {}, and return a == B{}
    [$._expression, $.type_initializer],
    [$.type_expression, $.type_initializer],

    // return {}, and for {}
    [$.block, $.map_init_expression],

    // thread(a), and []thread (A, B)
    [$._expression, $.thread_type],

    // a(shared), a(shared b), and a(shared: b)
    [$._expression, $.modifier],
    [$._expression, $.keyed_element],

    // { a: 1 }, and { a: for { … } }
    [$._expression, $.label_name],
    [$._type_value, $.label_name],

    // { if a { b }, c: d }, and { if a { b } }
    [$._expression, $.map_init_expression],

    // enum A { b = sql c }, and enum A { b = sql db {} }
    [$._expression, $.sql_expression],

    // for select {}, and for select() {}
    [$._expression, $.select_expression],

    // [a][0], and [a]int
    [$.array_creation, $._fixed_array_value],

    // for a, b in c, and for a, b := 0, 1; …
    [$._expression, $.range_clause],

    // [2]A[B]{}, and [2]A[b, c]
    [$._proper_type, $.generic_type],

    // struct A { B[C.d] }, and struct A { B [C.d]int }
    [$._proper_type, $._size],

    // struct A { B int }, and struct A { B }
    [$.field_declaration, $.embedded_type],

    // match a { fn () { b } }, and match a { b { fn () {} } }
    [$.function_type, $.function_literal],

    // fn (a A) b() { … }, and fn (a A) { … }
    [$.receiver, $.parameter_declaration],
    [$.receiver, $._proper_type],

    // fn a(shared int), and fn a(shared b int)
    [$.receiver, $.parameter_declaration, $.modifier],
  ],

  rules: {
    source_file: $ => seq(optional($.shebang), optional($._statements)),

    shebang: _ => token(prec(1, /#![^\n]*/)),

    line_comment: _ => /\/\/[^\n]*/,

    // One can go inside of another
    block_comment: _ => token(comment(comment(comment(/[^*]/)))),

    _statements: $ => lines($, choice($._declaration, $._statement), repeat1(";")),

    // Declarations

    _declaration: $ =>
      choice(
        $.module_clause,
        $.import_declaration,
        $.const_declaration,
        $.global_var_declaration,
        $.type_declaration,
        $.function_declaration,
        $.struct_declaration,
        $.enum_declaration,
        $.interface_declaration,
      ),

    module_clause: $ => seq(optional($.attributes), "module", field("name", $.identifier)),

    import_declaration: $ =>
      seq(
        "import",
        field("path", $.import_path),
        optional(seq("as", field("alias", $.identifier))),
        optional(field("names", $.import_names)),
      ),

    import_path: $ => list($.identifier, "."),

    import_names: $ => seq("{", lines($, $._name, ","), "}"),

    const_declaration: $ =>
      seq(
        optional($.attributes),
        optional("pub"),
        "const",
        choice($.const_definition, seq("(", optional(lines($, $.const_definition)), ")")),
      ),

    const_definition: $ =>
      seq(
        field("name", choice($._name, $.foreign_name)),
        choice(seq(choice("=", ":="), field("value", $._expression)), field("type", $._type)),
      ),

    global_var_declaration: $ =>
      seq(
        optional($.attributes),
        optional("pub"),
        "__global",
        optional("const"),
        choice($.global_var_definition, seq("(", optional(lines($, $.global_var_definition)), ")")),
      ),

    global_var_definition: $ =>
      seq(
        repeat($.modifier),
        field("name", choice($._name, $.foreign_name)),
        choice(field("type", $._type), seq(optional(field("type", $._type)), "=", field("value", $._expression))),
        optional(alias($._field_attributes, $.attributes)),
      ),

    type_declaration: $ =>
      seq(
        optional($.attributes),
        optional("pub"),
        "type",
        field("name", choice($._type_name, $.foreign_name)),
        optional($.type_parameters),
        "=",
        field("type", choice($._type, $.sum_type)),
      ),

    sum_type: $ =>
      choice(
        seq(optional("|"), choice($._type, $.named_variant), repeat1(seq("|", choice($._type, $.named_variant)))),
        $.named_variant,
      ),

    named_variant: $ => seq(field("name", $._type_name), "(", field("type", $._type), ")"),

    function_declaration: $ =>
      prec.right(
        seq(
          optional($.attributes),
          optional("pub"),
          optional("comptime"),
          "fn",
          optional(field("receiver", $.receiver)),
          optional(seq(field("type", $._type_name), ".")),
          field("name", choice($._param_name, alias($._capital, $.identifier), $.foreign_name, $.operator_name)),
          optional($.type_parameters),
          $._signature,
          repeat($.contract),
          optional(field("body", $._body)),
        ),
      ),

    operator_name: _ => choice(...METHODS, seq("[", "]", optional(token.immediate("=")))),

    receiver: $ =>
      choice(
        prec(
          1,
          seq(
            "(",
            repeat($.modifier),
            field("name", choice($.identifier, alias($._builtin_type, $.identifier))),
            field("type", $._type),
            ")",
          ),
        ),
        seq("(", field("type", alias($._capital, $.type_identifier)), ")"),
      ),

    _signature: $ =>
      prec.right(
        seq(field("parameters", $.parameter_list), optional(field("result", choice($._type, $.multi_return_type)))),
      ),

    parameter_list: $ =>
      seq(
        "(",
        optional(seq(list(choice($.parameter_declaration, "..."), choice(",", $._newline)), optional(","))),
        ")",
      ),

    parameter_declaration: $ =>
      choice(
        prec.dynamic(
          1,
          prec(1, seq(repeat($.modifier), field("name", $._param_name), optional("..."), field("type", $._type))),
        ),
        seq(repeat($.modifier), optional("..."), field("type", $._type)),
      ),

    // requires a > 0
    contract: $ =>
      seq(
        $._contract_newline,
        choice(...["decreases", "ensures", "modifies", "requires"].map(it => prec(1, it))),
        list($._expression, ","),
      ),

    type_parameters: $ => seq("[", list($.type_parameter, ","), "]"),

    type_parameter: $ =>
      seq(
        field("name", choice($._capital_name, $.lifetime)),
        optional(field("constraint", choice($._capital_name, $.qualified_type))),
      ),

    // `{` can go in the next line
    _body: $ => seq(optional($._body_newline), $.block),

    struct_declaration: $ =>
      seq(
        optional($.attributes),
        optional("pub"),
        choice("struct", "union"),
        field("name", choice($._type_name, $.foreign_name)),
        optional($.type_parameters),
        optional(seq("implements", list($._type, ","))),
        optional($._body_newline),
        field("body", $.struct_body),
      ),

    struct_body: $ =>
      seq(
        "{",
        repeat(seq(choice($.field_scope, $.field_declaration, $.embedded_type), optional(choice($._newline, ";", ",")))),
        "}",
      ),

    // pub mut:
    field_scope: _ => seq(choice("__global", "module", "mut", "pub", seq("pub", "mut")), ":"),

    field_declaration: $ =>
      seq(
        optional(choice("mut", "pub", seq("pub", "mut"), "volatile")),
        field("name", $._field_name),
        field("type", $._type),
        optional(seq("=", field("default", $._expression))),
        optional(alias($._field_attributes, $.attributes)),
      ),

    embedded_type: $ =>
      seq(
        choice(alias($._capital, $.type_identifier), $.foreign_name, $.qualified_type, $.generic_type),
        optional(seq("=", field("default", $._expression))),
        optional(alias($._field_attributes, $.attributes)),
      ),

    enum_declaration: $ =>
      seq(
        optional($.attributes),
        optional("pub"),
        "enum",
        field("name", choice($._type_name, $.foreign_name)),
        optional(seq("as", field("type", $._type))),
        optional($._body_newline),
        field("body", $.enum_body),
      ),

    enum_body: $ => seq("{", repeat(seq($.enum_member, optional(choice($._newline, ",", ";")))), "}"),

    enum_member: $ =>
      seq(
        field("name", $._field),
        optional(seq("=", field("value", $._expression))),
        optional(alias($._field_attributes, $.attributes)),
      ),

    interface_declaration: $ =>
      seq(
        optional($.attributes),
        optional("pub"),
        "interface",
        field("name", choice($._type_name, $.foreign_name)),
        optional($.type_parameters),
        optional(seq("implements", list($._type, ","))),
        optional($._body_newline),
        field("body", $.interface_body),
      ),

    interface_body: $ =>
      seq(
        "{",
        optional(
          lines(
            $,
            choice(
              $.field_scope,
              seq(optional($.attributes), choice($.field_declaration, $.method_declaration)),
              $.embedded_type,
            ),
            ";",
          ),
        ),
        "}",
      ),

    method_declaration: $ =>
      seq(
        field("name", choice($._member, as_name($, "field_identifier", ...FIELDS))),
        optional($.type_parameters),
        $._signature,
        optional(alias($._field_attributes, $.attributes)),
      ),

    // Attributes

    attributes: $ => prec.right(repeat1(seq($.attribute, optional($._newline)))),

    // The ones with no `@` are from before
    attribute: $ => seq(choice("@[", alias($._attribute_open, "[")), $._attribute_body),

    _field_attributes: $ =>
      repeat1(alias(seq(choice("@[", alias($._field_attribute_open, "[")), $._attribute_body), $.attribute)),

    _attribute_body: $ => seq(lines($, choice(seq("if", $._expression), $._attribute), ";", ","), "]"),

    _attribute: $ =>
      seq(
        field("name", choice($.attribute_name, $._string)),
        optional(choice(seq(":", field("value", $._attribute_value)), $.attribute_arguments)),
      ),

    attribute_name: $ => list($._attribute_word, "."),

    _attribute_word: $ =>
      choice(
        $.identifier,
        alias($._capital, $.identifier),
        alias($._builtin_type, $.identifier),
        as_name($, "identifier", "volatile", ...FIELDS.filter(word => word != "if")),
      ),

    attribute_arguments: $ =>
      seq("(", optional(list(seq(optional(seq(field("name", $.identifier), ":")), $._attribute_value), ",")), ")"),

    _attribute_value: $ =>
      choice(
        $._string,
        $.int_literal,
        $.float_literal,
        $.true,
        $.false,
        $.enum_fetch,
        $.unary_expression,
        $.selector_expression,
        $._param_name,
        alias($._capital, $.identifier),
      ),

    // Statements

    block: $ => seq(open, optional(repeat1(";")), optional($._statements), "}"),

    _statement: $ =>
      choice(
        $._expression,
        $.expression_list,
        $.var_declaration,
        $.assignment_statement,
        $.send_statement,
        $.assert_statement,
        $.asm_statement,
        $.break_statement,
        $.continue_statement,
        $.defer_statement,
        $.for_statement,
        $.goto_statement,
        $.hash_statement,
        $.labeled_statement,
        $.return_statement,
        $.block,
      ),

    expression_list: $ => prec.right(seq($._item, repeat1(seq(",", $._item)))),

    _item: $ => choice($._expression, $.mutable_expression),

    mutable_expression: $ => prec.right(PREC.unary, seq($.modifier, optional($.modifier), $._expression)),

    modifier: _ => prec(1, choice("atomic", "mut", "shared", "static", "volatile")),

    var_declaration: $ =>
      prec.right(
        seq(
          field("left", choice($._item, $.expression_list)),
          ":=",
          field("right", choice($._item, $.expression_list)),
          optional(alias($._field_attributes, $.attributes)),
        ),
      ),

    assignment_statement: $ =>
      prec.right(
        seq(
          field("left", choice($._expression, $.expression_list)),
          field("operator", choice(...ASSIGNMENTS)),
          field("right", choice($._item, $.expression_list)),
        ),
      ),

    send_statement: $ => seq(field("channel", $._expression), "<-", field("value", $._expression)),

    assert_statement: $ => seq("assert", $._expression, optional(seq(",", field("message", $._expression)))),

    break_statement: $ => seq("break", optional($.label_name)),

    continue_statement: $ => seq("continue", optional($.label_name)),

    goto_statement: $ => seq("goto", $.label_name),

    label_name: $ => $._name,

    labeled_statement: $ => prec.dynamic(-1, seq($.label_name, ":", optional($._statement))),

    defer_statement: $ => seq("defer", optional(seq("(", choice("fn", $._expression), ")")), field("body", $._body)),

    return_statement: $ => seq("return", optional(choice($._item, $.expression_list))),

    for_statement: $ =>
      seq(
        choice("for", "$for"),
        optional(choice($._expression, $.mutable_expression, $.range_clause, $.for_clause)),
        field("body", $._body),
      ),

    range_clause: $ =>
      prec.dynamic(
        1,
        seq(
          field("left", list(seq(repeat($.modifier), $.identifier), ",")),
          "in",
          field("right", choice($._item, $.range)),
        ),
      ),

    for_clause: $ =>
      prec.left(
        seq(
          optional(field("initializer", $._simple_statement)),
          ";",
          optional(field("condition", $._expression)),
          ";",
          optional(field("update", $._simple_statement)),
        ),
      ),

    _simple_statement: $ => choice($._expression, $.expression_list, $.var_declaration, $.assignment_statement),

    // #include <stdio.h>
    hash_statement: $ => seq(optional($.attributes), alias(/#([^\[!\n][^\n]*)?/, $.hash_line)),

    // asm amd64 { mov rax, a ; =r (b) ; ; rax }
    asm_statement: $ =>
      seq(
        "asm",
        repeat(choice("goto", "volatile")),
        repeat(field("modifier", $._asm_name)),
        "{",
        optional(lines($, $.asm_instruction)),
        repeat($.asm_clause),
        "}",
      ),

    asm_instruction: $ =>
      choice(
        seq(field("label", choice($._asm_name, $.int_literal)), ":"),
        seq(field("name", $._asm_name), repeat($._asm_operand)),
        repeat1($._string),
      ),

    asm_clause: $ => seq(";", repeat(choice($._asm_operand, $._newline))),

    _asm_name: $ => alias(/[A-Za-z_.][\w.\-]*/, $.identifier),

    _asm_operand: $ =>
      choice(
        $._asm_name,
        $.int_literal,
        $.float_literal,
        $.rune_literal,
        $._string,
        $.asm_operator,
        seq("(", repeat($._asm_operand), ")"),
        seq("[", repeat($._asm_operand), "]"),
        seq("{", repeat($._asm_operand), "}"),
      ),

    asm_operator: _ => /[^\s\w\d;{}()\[\]'"`]/,

    // Expressions

    _expression: $ =>
      choice(
        $.identifier,
        as_name($, "identifier", ...WORDS),
        prec(1, alias("shared", $.identifier)),
        $._type_value,
        $.pseudo_variable,
        $._string,
        $.rune_literal,
        $.int_literal,
        $.float_literal,
        $.true,
        $.false,
        $.none,
        $.nil,
        $.array_creation,
        $.map_init_expression,
        $.type_initializer,
        $.enum_fetch,
        $.parenthesized_expression,
        $.unary_expression,
        $.binary_expression,
        $.is_expression,
        $.in_expression,
        $.as_type_cast_expression,
        $.selector_expression,
        $.index_expression,
        $.call_expression,
        $.comptime_block,
        $.inc_expression,
        $.dec_expression,
        $.option_propagation_expression,
        $.result_propagation_expression,
        $.or_block_expression,
        $.function_literal,
        $.if_expression,
        $.match_expression,
        $.select_expression,
        $.lock_expression,
        $.unsafe_expression,
        $.go_expression,
        $.sql_expression,
        $.type_expression,
      ),

    // A type where a value goes, as in `sizeof([]int)`
    type_expression: $ => choice($._literal_type, $.function_type, alias($._fixed_array_value, $.fixed_array_type)),

    _fixed_array_value: $ => seq("[", field("size", $._expression), "]", field("element", $._type)),

    // A name with a capital is a type: `Color.red`, `mod.Color(1)`, `Pair[int]{}`
    _type_value: $ =>
      choice(
        $._capital_name,
        $.comptime_name,
        alias("$comptime", $.comptime_name),
        $.foreign_name,
        alias($._qualified_value, $.qualified_type),
        alias($._generic_value, $.generic_type),
      ),

    _qualified_value: $ =>
      prec(PREC.postfix, seq(field("module", $._expression), ".", field("name", alias($._capital, $.type_identifier)))),

    _generic_value: $ =>
      prec(
        PREC.postfix,
        seq(
          field("type", choice($._capital_name, $.foreign_name, alias($._qualified_value, $.qualified_type))),
          alias($._value_arguments, $.type_arguments),
        ),
      ),

    _value_arguments: $ => seq("[", list($._expression, ","), "]"),

    parenthesized_expression: $ => seq("(", $._item, ")"),

    unary_expression: $ =>
      prec(
        PREC.unary,
        seq(field("operator", choice("!", "&", "&&", "*", "**", "+", "-", "<-", "~")), field("operand", $._expression)),
      ),

    binary_expression: $ =>
      choice(
        ...OPERATORS.map(([level, signs]) =>
          prec.left(
            level,
            seq(field("left", $._expression), field("operator", choice(...signs)), field("right", $._expression)),
          ),
        ),
        // a << ...b
        prec.left(
          PREC.product,
          seq(field("left", $._expression), field("operator", "<<"), field("right", $.spread_expression)),
        ),
      ),

    is_expression: $ =>
      prec.left(
        PREC.compare,
        seq(
          field("left", choice($._expression, $.mutable_expression)),
          field("operator", choice("is", alias($._not_is, "!is"))),
          field("right", $._type),
        ),
      ),

    in_expression: $ =>
      prec.left(
        PREC.compare,
        seq(
          field("left", $._expression),
          field("operator", choice("in", alias($._not_in, "!in"))),
          field("right", choice($._expression, $.range)),
        ),
      ),

    as_type_cast_expression: $ => prec.left(PREC.postfix, seq($._expression, "as", field("type", $._type))),

    selector_expression: $ =>
      prec.left(
        PREC.postfix,
        seq(field("operand", $._expression), ".", field("field", choice($._member, $.comptime_field))),
      ),

    // $comptime { a := 1; a + 1 }
    comptime_block: $ => prec(1, seq(alias("$comptime", $.comptime_name), field("body", $.block))),

    // a.$(name), a.$method()
    comptime_field: $ => choice(seq("$(", $._expression, ")"), $.comptime_name),

    enum_fetch: $ => seq(".", field("name", $._field)),

    index_expression: $ =>
      prec.left(
        PREC.postfix,
        seq(
          field("operand", $._expression),
          choice("[", "#["),
          list(field("index", choice($._item, $.range)), ","),
          optional(","),
          "]",
        ),
      ),

    range: $ =>
      prec.right(
        seq(
          optional(field("start", $._expression)),
          field("operator", choice("..", "...")),
          optional(field("end", $._expression)),
        ),
      ),

    call_expression: $ =>
      prec.left(PREC.postfix, seq(field("function", $._expression), field("arguments", $.argument_list))),

    argument_list: $ => seq("(", optional(lines($, $._argument, ",")), ")"),

    _argument: $ => choice($._item, $.keyed_element, $.spread_expression, $.short_lambda),

    keyed_element: $ => prec(1, seq(field("key", $._field), ":", field("value", choice($._item, $.short_lambda)))),

    spread_expression: $ => prec(PREC.unary, seq("...", $._expression)),

    short_lambda: $ =>
      prec.right(
        seq(
          choice("||", seq("|", optional(list(seq(repeat($.modifier), $.identifier), ",")), "|")),
          field("body", choice($._expression, alias($._lambda_assignment, $.assignment_statement))),
        ),
      ),

    _lambda_assignment: $ =>
      seq(field("left", $._expression), field("operator", choice(...ASSIGNMENTS)), field("right", $._expression)),

    inc_expression: $ => prec.left(PREC.postfix, seq($._expression, "++")),

    dec_expression: $ => prec.left(PREC.postfix, seq($._expression, "--")),

    option_propagation_expression: $ => prec.left(PREC.postfix, seq($._expression, "?")),

    result_propagation_expression: $ => prec.left(PREC.postfix, seq($._expression, "!")),

    or_block_expression: $ => prec.left(PREC.postfix, seq($._expression, "or", field("body", $._body))),

    array_creation: $ =>
      seq("[", optional(lines($, choice($._expression, $.spread_expression), ",")), "]"),

    // The last two are of the conditions of a `dynamic` query: { if a { b == a }, c == 1 }
    map_init_expression: $ =>
      prec.dynamic(
        1,
        seq(
          "{",
          optional(
            lines($, choice($.map_element, $.spread_expression, $.if_expression, $.binary_expression), repeat1(",")),
          ),
          "}",
        ),
      ),

    map_element: $ => seq(field("key", $._expression), ":", field("value", $._expression)),

    type_initializer: $ =>
      prec.dynamic(
        1,
        choice(
          seq(
            field("type", choice($._type_value, $._literal_type, alias($._fixed_array_value, $.fixed_array_type))),
            field("body", $.initializer_body),
          ),
          seq(field("type", choice("struct", "union")), field("body", alias($._anon_body, $.initializer_body))),
          // array{ len: 1 }
          seq(
            field("type", choice(alias($.identifier, $.type_identifier), as_name($, "type_identifier", "map"))),
            field("body", alias($._attached_body, $.initializer_body)),
          ),
          // [4]int[1, 2, 3, 4]
          seq(
            field("type", choice(alias($._fixed_array_value, $.fixed_array_type), $.counted_array_type)),
            field("body", alias($._bracket_body, $.initializer_body)),
          ),
        ),
      ),

    _bracket_body: $ => seq("[", optional(lines($, $._expression, ",")), "]"),

    // [..]int[1, 2]
    counted_array_type: $ => seq("[", "..", "]", field("element", $._type)),

    initializer_body: $ => prec(1, seq(open, optional($._initializers), "}")),

    _anon_body: $ =>
      seq(open, lines($, choice($.keyed_element, $._string, $.int_literal, $.float_literal), ","), "}"),

    _attached_body: $ => seq(attached, optional($._initializers), "}"),

    _initializers: $ => lines($, choice($._item, $.spread_expression, $.keyed_element, $.map_element), ","),

    function_literal: $ =>
      seq("fn", optional($.capture_list), optional($.type_parameters), $._signature, field("body", $._body)),

    capture_list: $ => seq("[", list(seq(repeat($.modifier), $.identifier), ","), optional(","), "]"),

    if_expression: $ =>
      prec.right(
        seq(
          choice("if", "$if"),
          field("condition", choice($._item, $.var_declaration)),
          field("consequence", $._body),
          optional(seq(choice("else", "$else"), field("alternative", choice($._body, $.if_expression)))),
        ),
      ),

    match_expression: $ =>
      seq(
        choice("match", "$match"),
        field("value", $._item),
        optional($._body_newline),
        open,
        repeat(seq($.match_arm, optional($._newline))),
        "}",
      ),

    // `A { b } &C { d }` is two of them before it is the `A{ b } & C` of one
    match_arm: $ =>
      prec.dynamic(
        2,
        seq(
          choice(
            "else",
            "$else",
            seq(list(field("pattern", choice($._expression, $.range)), repeat1(",")), optional(repeat1(","))),
          ),
          field("body", $._body),
        ),
      ),

    select_expression: $ =>
      seq("select", optional($._body_newline), "{", repeat(seq($.select_arm, optional($._newline))), "}"),

    select_arm: $ =>
      seq(
        choice("else", $._expression, $.var_declaration, $.assignment_statement, $.send_statement),
        field("body", $._body),
      ),

    lock_expression: $ =>
      seq(
        list(seq(choice("lock", "rlock"), optional(choice($._expression, $.expression_list))), ";"),
        field("body", $._body),
      ),

    unsafe_expression: $ => seq("unsafe", $._body),

    go_expression: $ => prec.right(PREC.unary, seq(choice("go", "spawn"), $._expression)),

    sql_expression: $ =>
      seq("sql", field("connection", $._path), "{", repeat(choice($.sql_clause, $._newline, ";")), "}"),

    _path: $ => choice($.identifier, alias($._path_selector, $.selector_expression)),

    _path_selector: $ =>
      seq(field("operand", $._path), ".", field("field", alias($.identifier, $.field_identifier))),

    sql_clause: $ =>
      prec.right(
        seq(
          repeat1($.sql_keyword),
          optional(list(seq($._expression, optional(seq("=", $._expression))), ",")),
        ),
      ),

    sql_keyword: _ => prec(1, choice(...SQL)),

    // Types

    _type: $ =>
      choice(
        alias($.identifier, $.type_identifier),
        // The ones only V's own library writes
        as_name($, "type_identifier", "map", "type"),
        $._proper_type,
      ),

    _proper_type: $ =>
      choice(
        $._capital_name,
        $.foreign_name,
        $.qualified_type,
        $.generic_type,
        $.comptime_name,
        $.comptime_type,
        $.fixed_array_type,
        $.counted_array_type,
        $.function_type,
        $.pointer_type,
        $.modified_type,
        $.result_type,
        $.typeof_type,
        $._literal_type,
      ),

    typeof_type: $ =>
      prec.right(1, seq("typeof", $.argument_list, repeat(seq(".", alias($.identifier, $.field_identifier))))),

    // $comptime(name(a))
    comptime_type: $ => prec(1, seq(choice($.comptime_name, alias("$comptime", $.comptime_name)), $.argument_list)),

    // The ones that a value can't start as
    _literal_type: $ =>
      choice(
        $.array_type,
        $.map_type,
        $.channel_type,
        $.thread_type,
        $.option_type,
        $.anon_struct_type,
      ),

    qualified_type: $ =>
      prec(1, seq(repeat1(prec(2, seq(field("module", $.identifier), "."))), field("name", $._type_name))),

    generic_type: $ =>
      seq(
        field("type", choice(alias($._capital, $.type_identifier), $.qualified_type, $.foreign_name)),
        $.type_arguments,
      ),

    type_arguments: $ => seq("[", list(choice($._proper_type, $.lifetime), ","), "]"),

    pointer_type: $ => seq(choice("&", "&&"), optional($.lifetime), $._type),

    lifetime: _ => /'[a-z]\w*/,

    modified_type: $ => prec(-1, seq($.modifier, $._type)),

    array_type: $ => prec(1, seq("[", "]", field("element", $._type))),

    fixed_array_type: $ => seq("[", field("size", $._size), "]", field("element", $._type)),

    _size: $ =>
      choice(
        $.int_literal,
        $.foreign_name,
        $._path,
        alias($._size_operation, $.binary_expression),
        alias($._size_call, $.call_expression),
        alias($._size_group, $.parenthesized_expression),
        $.comptime_type,
      ),

    _size_group: $ => seq("(", $._size, ")"),

    _size_call: $ => seq(field("function", $.identifier), field("arguments", $.argument_list)),

    _size_operation: $ =>
      prec.left(
        seq(field("left", $._size), field("operator", choice("*", "+", "-", "/", "<<")), field("right", $._size)),
      ),

    map_type: $ =>
      prec(
        1,
        seq(
          "map",
          token.immediate("["),
          field("key", $._type),
          "]",
          field("value", choice($._type, $.multi_return_type)),
        ),
      ),

    channel_type: $ => prec.right(seq("chan", optional(field("element", $._type)))),

    thread_type: $ =>
      choice(prec(-1, "thread"), prec.right(seq("thread", field("element", choice($._type, $.multi_return_type))))),

    function_type: $ => seq("fn", $._signature),

    option_type: $ => prec.right(seq("?", optional(choice($._type, $.multi_return_type)))),

    result_type: $ => prec.right(seq("!", optional(choice($._type, $.multi_return_type)))),

    multi_return_type: $ =>
      seq("(", list(choice($._type, alias($._named_return, $.parameter_declaration)), ","), optional(","), ")"),

    _named_return: $ => seq(field("name", $.identifier), field("type", $._type)),

    anon_struct_type: $ => seq(choice("struct", "union"), field("body", $.struct_body)),

    // Names

    identifier: _ => /@?[a-z_]\w*/,

    _capital: _ => /[A-Z]\w*/,

    _name: $ => choice($.identifier, alias($._capital, $.identifier)),

    _field: $ => choice($._field_name, alias("volatile", $.field_identifier)),

    _field_name: $ =>
      choice(
        as_name($, "field_identifier", ...FIELDS),
        alias($.identifier, $.field_identifier),
        alias($._capital, $.field_identifier),
        alias($._builtin_type, $.field_identifier),
      ),

    _param_name: $ =>
      choice($.identifier, alias($._builtin_type, $.identifier), as_name($, "identifier", ...WORDS)),

    _member: $ => choice(alias($.identifier, $.field_identifier), alias($._builtin_type, $.field_identifier)),

    _capital_name: $ => choice(alias($._capital, $.type_identifier), alias($._builtin_type, $.type_identifier)),

    _type_name: $ => choice($._capital_name, alias($.identifier, $.type_identifier)),

    _builtin_type: _ => choice(...TYPES),

    // C.printf, JS.Math.abs
    foreign_name: _ => token(prec(1, /(C|JS|WASM)(\.\w+)+/)),

    comptime_name: _ => /\$[a-z_]\w*/,

    pseudo_variable: _ => token(prec(1, /@[A-Z][A-Z_]+/)),

    // Literals

    none: _ => "none",

    nil: _ => "nil",

    true: _ => "true",

    false: _ => "false",

    int_literal: _ => /0[xX][0-9a-fA-F_]+|0[bB][01_]+|0[oO][0-7_]+|[0-9][0-9_]*/,

    float_literal: _ =>
      token(
        choice(
          /[0-9][0-9_]*\.[0-9][0-9_]*([eE][+\-]?[0-9]+)?/,
          /[0-9][0-9_]*[eE][+\-]?[0-9]+/,
          /\.[0-9][0-9_]*([eE][+\-]?[0-9]+)?/,
        ),
      ),

    rune_literal: _ => /`(\\.|[^`\\\n])+`/,

    _string: $ => choice($.interpreted_string_literal, $.c_string_literal, $.raw_string_literal),

    interpreted_string_literal: $ => choice(string($, "'", "'", /[^'\\$]+/), string($, '"', '"', /[^"\\$]+/)),

    c_string_literal: $ =>
      choice(string($, choice("c'", "js'"), "'", /[^'\\$]+/), string($, choice('c"', 'js"'), '"', /[^"\\$]+/)),

    raw_string_literal: _ => token(choice(/r'[^']*'/, /r"[^"]*"/)),

    escape_sequence: _ =>
      token.immediate(prec(1, /\\(u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|u\{[0-9a-fA-F]+\}|x[0-9a-fA-F]{2}|[0-7]{3}|\r?\n|.)/)),

    string_interpolation: $ => seq("${", $._expression, optional($.format_specifier), "}"),

    // ${x:+08.2f}
    format_specifier: $ =>
      seq(":", repeat1(choice(token.immediate(/[^(){}'"\n]+/), seq(token.immediate("("), $._expression, ")")))),
  },
});
