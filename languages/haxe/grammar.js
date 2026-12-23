// https://haxe.org/manual/introduction.html
//
// All is an expression, also what looks like a statement. Of a `#if` the first branch is the code and
// the others are text, as they can begin and end anywhere.

const PREC = {
  body: 0,
  assign: 1,
  arrow: 2,
  ternary: 3,
  or: 4,
  and: 5,
  range: 6,
  compare: 7,
  bit: 8,
  shift: 9,
  add: 10,
  multiply: 11,
  modulo: 12,
  unary: 13,
  postfix: 14,
};

const list = rule => seq(rule, repeat(seq(",", rule)), optional(","));

module.exports = grammar({
  name: "haxe",

  externals: $ => [$._automatic_semicolon, $._inner_semicolon, $.preprocessor_text, $._whole_float, $._recovering],

  word: $ => $.identifier,

  extras: $ => [
    /[\s\uFEFF\u00A0]/,
    $.comment,
    $.preprocessor_if,
    $.preprocessor_else,
    $.preprocessor_end,
    $.preprocessor_message,
  ],

  supertypes: $ => [$.declaration, $.expression],

  conflicts: $ => [[$.structure_type], [$.function_declaration, $.expression], [$.type, $._path_part], [$.parameter, $.expression], [$.path], [$._modifiers], [$.modifier, $.local_declaration], [$.modifier, $.function_expression], [$.modifier, $.macro_expression], ],

  rules: {
    // The branch of a `#if` that is out of the tree can be any piece, so statements go too
    module: $ =>
      seq(
        repeat(
          choice($.package_statement, $.import_statement, $.using_statement, $.declaration, $._statement),
        ),
        optional($._modifiers),
      ),

    package_statement: $ => seq("package", optional(field("name", $.path)), $._semicolon),

    import_statement: $ =>
      seq(
        "import",
        field("path", $.path),
        optional(choice(seq(".", "*"), seq(choice("as", "in"), field("alias", $.identifier)))),
        $._semicolon,
      ),

    using_statement: $ => seq("using", field("path", $.path), $._semicolon),

    path: $ => seq($.identifier, repeat(seq(".", choice($.identifier, alias("macro", $.identifier))))),

    declaration: $ =>
      choice(
        $.class_declaration,
        $.interface_declaration,
        $.enum_declaration,
        $.abstract_declaration,
        $.typedef_declaration,
        $.function_declaration,
        $.variable_declaration,
      ),

    _modifiers: $ =>
      choice(
        seq($._metadata, optional(seq($.modifier, repeat(choice($.metadata, $.modifier))))),
        seq($.modifier, repeat(choice($.metadata, $.modifier))),
      ),

    _metadata: $ => prec.right(repeat1($.metadata)),

    modifier: _ =>
      choice(
        "abstract",
        "dynamic",
        "extern",
        "final",
        "inline",
        "macro",
        "overload",
        "override",
        "private",
        "public",
        "static",
      ),

    metadata: $ =>
      prec.right(
        seq(
          choice("@", "@:"),
          field("name", alias(token.immediate(/[A-Za-z_$][\w.]*/), $.identifier)),
          optional(seq(token.immediate("("), optional(list($.expression)), ")")),
        ),
      ),

    class_declaration: $ =>
      seq(
        optional($._modifiers),
        "class",
        field("name", $._name),
        optional($.type_params),
        repeat($.heritage),
        field("body", $.class_body),
      ),

    interface_declaration: $ =>
      seq(
        optional($._modifiers),
        "interface",
        field("name", $._name),
        optional($.type_params),
        repeat($.heritage),
        field("body", $.class_body),
      ),

    heritage: $ => seq(choice("extends", "implements"), $._type),

    class_body: $ => seq("{", repeat(choice($.function_declaration, $.variable_declaration)), "}"),

    enum_declaration: $ =>
      seq(
        optional($._modifiers),
        "enum",
        field("name", $._name),
        optional($.type_params),
        field("body", $.enum_body),
      ),

    enum_body: $ => seq("{", repeat($.enum_constructor), "}"),

    enum_constructor: $ =>
      seq(
        repeat($.metadata),
        field("name", $._name),
        optional($.type_params),
        optional($.parameters),
        optional(seq(":", field("type", $._type))),
        $._semicolon,
      ),

    abstract_declaration: $ =>
      seq(
        optional($._modifiers),
        optional("enum"),
        "abstract",
        field("name", $._name),
        optional($.type_params),
        optional(seq("(", $._type, ")")),
        repeat(seq(choice("from", "to"), $._type)),
        field("body", $.class_body),
      ),

    typedef_declaration: $ =>
      seq(
        optional($._modifiers),
        "typedef",
        field("name", $._name),
        optional($.type_params),
        "=",
        field("type", $._type),
        $._semicolon,
      ),

    function_declaration: $ =>
      seq(
        optional($._modifiers),
        "function",
        field("name", choice($._name, "new")),
        optional($.type_params),
        $.parameters,
        optional(seq(":", field("type", $._type))),
        choice(
          field("body", $.block),
          seq(field("body", $.expression), $._semicolon),
          ";",
        ),
      ),

    variable_declaration: $ =>
      seq(
        optional($._modifiers),
        choice("var", alias($._final, "final")),
        $.variable,
        repeat(seq(",", $.variable)),
        $._semicolon,
      ),

    // `final` is also a modifier, of classes and functions
    _final: _ => prec(1, "final"),

    variable: $ =>
      prec.right(
        seq(
          repeat($.metadata),
          optional("?"),
          field("name", $._name),
          optional($.access),
          optional(seq(":", field("type", $._type))),
          optional(seq("=", field("value", $.expression))),
        ),
      ),

    access: $ => seq("(", $._accessor, ",", $._accessor, ")"),
    _accessor: $ => choice("default", "null", "get", "set", "dynamic", "never", $.identifier),

    parameters: $ => seq("(", optional(list($.parameter)), ")"),

    parameter: $ =>
      seq(
        repeat($.metadata),
        optional(choice("?", "...")),
        field("name", $._name),
        optional(seq(":", field("type", $._type))),
        optional(seq("=", field("value", $.expression))),
      ),

    // Types

    type_params: $ => seq("<", list($._type_param), ">"),

    _type_param: $ => choice($._type, $.type_constraint, $._literal, $.array),

    type_constraint: $ =>
      seq(
        repeat($.metadata),
        field("name", $.identifier),
        choice(
          seq(":", $._type, optional(seq("=", $._type))),
          seq("=", $._type),
        ),
      ),

    _type: $ => choice($._type_atom, $.function_type, $.intersection_type),

    _type_atom: $ =>
      choice($.type, $.structure_type, $.optional_type, $.parenthesized_type, $.reification),

    type: $ =>
      prec.right(seq(repeat(seq($._path_part, ".")), field("name", choice($.identifier, alias($.dollar_identifier, $.identifier))), optional($.type_params))),

    _path_part: $ => alias($.identifier, $.package_name),

    optional_type: $ => seq("?", $._type_atom),

    parenthesized_type: $ => seq("(", $._type, ")"),

    intersection_type: $ => prec.left(1, seq($._type, "&", $._type)),

    function_type: $ =>
      prec.right(
        seq(choice($._type_atom, alias($._type_arguments, $.parameters)), "->", $._type),
      ),

    _type_arguments: $ =>
      seq(
        "(",
        optional(
          choice(
            list($.type_argument),
            seq($._type, ",", list(choice($._type, $.type_argument))),
          ),
        ),
        ")",
      ),

    type_argument: $ =>
      seq(optional(choice("?", "...")), field("name", $.identifier), ":", field("type", $._type)),

    structure_type: $ =>
      seq(
        "{",
        optional(
          choice(
            seq(
              choice($.structure_field, $.structure_extension),
              repeat(seq(",", choice($.structure_field, $.structure_extension))),
              optional(","),
            ),
            seq(
              repeat(seq($.structure_extension, ",")),
              repeat1(choice($.function_declaration, $.variable_declaration)),
            ),
          ),
        ),
        "}",
      ),

    structure_extension: $ => seq(">", $._type),

    structure_field: $ =>
      seq(repeat($.metadata), optional("?"), field("name", $._name), ":", field("type", $._type)),

    // Expressions

    block: $ => seq("{", repeat($._statement), "}"),

    _statement: $ => choice(seq($.expression, $._semicolon), ";"),

    _semicolon: $ => choice(";", $._automatic_semicolon),

    expression: $ =>
      choice(
        $._name,
        $._literal,
        $.this,
        $.super,
        $.array,
        $.map,
        $.object,
        $.block,
        $.parenthesized_expression,
        $.type_check,
        $.member_expression,
        $.subscript_expression,
        $.call_expression,
        $.new_expression,
        $.unary_expression,
        $.binary_expression,
        $.type_test,
        $.ternary_expression,
        $.assignment_expression,
        $.cast_expression,
        $.untyped_expression,
        $.macro_expression,
        $.metadata_expression,
        $.function_expression,
        $.arrow_function,
        $.local_declaration,
        $.if_expression,
        $.switch_expression,
        $.for_expression,
        $.while_expression,
        $.do_expression,
        $.try_expression,
        $.return_expression,
        $.throw_expression,
        $.break,
        $.continue,
        $.reification,
      ),

    this: _ => "this",
    super: _ => "super",
    break: _ => "break",
    continue: _ => "continue",

    _name: $ =>
      choice(
        $.identifier,
        alias(choice("from", "to", "get", "set", "never", "as", "is", "operator"), $.identifier),
        alias($.dollar_identifier, $.identifier),
      ),

    dollar_identifier: _ => /\$[A-Za-z_]\w*/,

    // https://haxe.org/manual/macro-reification-expression.html
    reification: $ =>
      seq(alias(/\$[abeipv]?\{/, "${"), $.expression, "}"),

    parenthesized_expression: $ => seq("(", $.expression, ")"),

    type_check: $ => seq("(", $.expression, ":", field("type", $._type), ")"),

    array: $ => seq("[", optional(list($.expression)), "]"),

    map: $ => seq("[", list($.pair), "]"),

    pair: $ => prec(PREC.arrow, seq(field("key", $.expression), "=>", field("value", $.expression))),

    object: $ => prec(1, seq("{", list($.object_field), "}")),

    object_field: $ =>
      seq(field("name", choice($._name, $.string)), ":", field("value", $.expression)),

    member_expression: $ =>
      prec(
        PREC.postfix,
        seq(
          field("object", $.expression),
          choice(".", "?."),
          field(
            "member",
            choice($._name, $.reification, alias(choice("new", "macro", "default", "dynamic", "null"), $.identifier)),
          ),
        ),
      ),

    subscript_expression: $ =>
      prec(PREC.postfix, seq(field("object", $.expression), "[", field("index", $.expression), "]")),

    call_expression: $ =>
      prec(PREC.postfix, seq(field("function", choice($.expression, $.super)), $.arguments)),

    arguments: $ => seq("(", optional(list($.expression)), ")"),

    new_expression: $ => prec(PREC.postfix, seq("new", field("type", $.type), $.arguments)),

    unary_expression: $ =>
      choice(
        prec(PREC.unary, seq(field("operator", choice("-", "!", "~", "++", "--", "...")), $.expression)),
        prec(PREC.postfix, seq($.expression, field("operator", choice("++", "--")))),
        prec(PREC.postfix, seq($.expression, field("operator", alias(token.immediate("!"), "!")))),
      ),

    binary_expression: $ =>
      choice(
        ...[
          [PREC.modulo, ["%"]],
          [PREC.multiply, ["*", "/"]],
          [PREC.add, ["+", "-"]],
          [PREC.shift, ["<<", ">>", ">>>"]],
          [PREC.bit, ["|", "&", "^"]],
          [PREC.compare, ["==", "!=", "<", "<=", ">", ">="]],
          [PREC.range, ["...", "in"]],
          [PREC.and, ["&&"]],
          [PREC.or, ["||", "??"]],
        ].map(([level, operators]) =>
          prec.left(
            level,
            seq(
              field("left", $.expression),
              field("operator", choice(...operators)),
              field("right", $.expression),
            ),
          ),
        ),
      ),

    type_test: $ => prec.left(PREC.compare, seq($.expression, "is", field("type", $._type))),

    ternary_expression: $ =>
      prec.right(
        PREC.ternary,
        seq(
          field("condition", $.expression),
          "?",
          field("consequence", $.expression),
          ":",
          field("alternative", $.expression),
        ),
      ),

    assignment_expression: $ =>
      prec.right(
        PREC.assign,
        seq(
          field("left", $.expression),
          field(
            "operator",
            choice(
              "=", "+=", "-=", "*=", "/=", "%=", "<<=", ">>=", ">>>=", "|=", "&=", "^=", "&&=", "||=", "??=",
            ),
          ),
          field("right", $.expression),
        ),
      ),

    cast_expression: $ =>
      prec.right(
        PREC.body,
        seq(
          "cast",
          choice($.expression, prec(1, seq("(", $.expression, ",", field("type", $._type), ")"))),
        ),
      ),

    untyped_expression: $ => prec.right(PREC.body, seq("untyped", $.expression)),

    macro_expression: $ =>
      prec.right(PREC.body, seq("macro", choice($.expression, seq(":", $._type), $.class_declaration, $._anonymous_class))),

    _anonymous_class: $ => alias($._nameless_class, $.class_declaration),
    _nameless_class: $ => seq("class", repeat($.heritage), field("body", $.class_body)),

    metadata_expression: $ => prec.right(PREC.unary, seq($._metadata, $.expression)),

    function_expression: $ =>
      prec.right(
        PREC.body,
        seq(
          optional("inline"),
          "function",
          field("name", optional($._name)),
          optional($.type_params),
          $.parameters,
          optional(seq(":", field("type", $._type))),
          field("body", $.expression),
        ),
      ),

    arrow_function: $ =>
      prec.right(
        PREC.assign,
        seq(choice(field("parameter", $.identifier), $.parameters), "->", field("body", $.expression)),
      ),

    local_declaration: $ =>
      prec.right(
        seq(
          optional("static"),
          choice("var", "final"),
          $.variable,
          repeat(seq(",", $.variable)),
        ),
      ),

    if_expression: $ =>
      prec.right(
        PREC.body,
        seq(
          "if",
          "(",
          field("condition", $.expression),
          ")",
          field("consequence", $.expression),
          optional(seq(optional($._inner_semicolon), "else", field("alternative", $.expression))),
        ),
      ),

    switch_expression: $ =>
      prec.right(seq("switch", field("value", $.expression), field("body", $.switch_body))),

    switch_body: $ => prec(2, seq("{", repeat($.case), "}")),

    case: $ =>
      seq(
        choice(
          seq(
            "case",
            field("pattern", $._pattern),
            repeat(seq(",", field("pattern", $._pattern))),
            optional(field("guard", $.guard)),
          ),
          "default",
        ),
        ":",
        repeat($._statement),
      ),

    _pattern: $ => choice($.expression, $.pair, $.capture),

    capture: $ => prec(1, seq(choice("var", "final"), field("name", $._name))),

    guard: $ => seq("if", "(", $.expression, ")"),

    for_expression: $ =>
      prec.right(
        PREC.body,
        seq(
          "for",
          "(",
          field("binding", choice($._name, alias($._key_value, $.pair))),
          "in",
          field("iterable", $.expression),
          ")",
          field("body", choice($.expression, $.pair)),
        ),
      ),

    _key_value: $ => seq(field("key", $._name), "=>", field("value", $._name)),

    while_expression: $ =>
      prec.right(
        PREC.body,
        seq("while", "(", field("condition", $.expression), ")", field("body", choice($.expression, ";"))),
      ),

    do_expression: $ =>
      prec.right(
        seq(
          "do",
          field("body", $.expression),
          optional($._inner_semicolon),
          "while",
          "(",
          field("condition", $.expression),
          ")",
        ),
      ),

    try_expression: $ =>
      prec.right(
        PREC.body,
        seq("try", field("body", $.expression), repeat1(seq(optional($._inner_semicolon), $.catch_clause))),
      ),

    catch_clause: $ =>
      prec.right(
        PREC.body,
        seq(
          "catch",
          "(",
          field("name", $._name),
          optional(seq(":", field("type", $._type))),
          ")",
          field("body", $.expression),
        ),
      ),

    return_expression: $ => prec.right(PREC.body, seq("return", optional($.expression))),
    throw_expression: $ => prec.right(PREC.body, seq("throw", $.expression)),

    // Literals

    _literal: $ => choice($.integer, $.float, $.bool, $.null, $.string, $.regex),

    integer: _ => /(0[xX][0-9a-fA-F_]+|0[bB][01_]+|\d[\d_]*)([iu](32|64))?/,
    float: $ =>
      choice(
        $._whole_float,
        /(\d[\d_]*\.\d[\d_]*([eE][+-]?\d[\d_]*)?|\.\d[\d_]*([eE][+-]?\d[\d_]*)?|\d[\d_]*[eE][+-]?\d[\d_]*)(f64)?|\d[\d_]*f64/,
      ),
    bool: _ => choice("true", "false"),
    null: _ => "null",

    regex: $ =>
      seq(
        "~/",
        field("pattern", alias(token.immediate(/([^\\\/\n\[]|\\.|\[([^\\\]\n]|\\.)*\])+/), $.regex_pattern)),
        token.immediate("/"),
        optional(field("flags", alias(token.immediate(/[a-z]+/), $.regex_flags))),
      ),

    string: $ =>
      choice(
        seq('"', repeat(choice(token.immediate(prec(1, /[^"\\]+/)), $.escape_sequence)), token.immediate('"')),
        seq(
          "'",
          repeat(
            choice(
              token.immediate(prec(1, /[^'\\$]+/)),
              token.immediate(prec(-1, "$")),
              alias(token.immediate("$$"), $.escape_sequence),
              $.escape_sequence,
              $.interpolation,
            ),
          ),
          token.immediate("'"),
        ),
      ),

    escape_sequence: _ =>
      token.immediate(/\\(x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|u\{[0-9a-fA-F]+\}|[0-7]{3}|[\s\S])/),

    interpolation: $ =>
      choice(
        seq(token.immediate("$"), alias(token.immediate(/[A-Za-z_]\w*/), $.identifier)),
        seq(token.immediate("${"), $.expression, "}"),
      ),

    // Conditional compilation

    preprocessor_if: $ => seq("#if", field("condition", $.preprocessor_condition)),
    preprocessor_else: $ =>
      seq(
        choice("#else", seq("#elseif", field("condition", $.preprocessor_condition))),
        $.preprocessor_text,
      ),
    preprocessor_end: _ => "#end",
    preprocessor_message: _ => /#(error|line)[^\n]*/,

    preprocessor_condition: _ =>
      token(/!*\s*([A-Za-z_][\w.\-]*|\((\([^()]*\)|\((\([^()]*\)|[^()])*\)|[^()])*\))/),

    comment: _ => token(choice(/\/\/[^\n]*/, /\/\*[^*]*\*+([^/*][^*]*\*+)*\//)),

    identifier: _ => /[A-Za-z_]\w*/,
  },
});
