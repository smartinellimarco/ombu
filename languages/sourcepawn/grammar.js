// https://wiki.alliedmods.net/Introduction_to_SourcePawn_1.7
// https://github.com/alliedmodders/sourcepawn/blob/master/compiler/parser.cpp

const list = (rule, separator = ",") => optional(list1(rule, separator));

const list1 = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)), optional(separator));

const directive = name => alias(token(prec(2, seq("#", /[ \t]*/, name))), "#" + name);

const BINARY = [
  [2, ["||"]],
  [3, ["&&"]],
  [4, ["|"]],
  [5, ["^"]],
  [6, ["&"]],
  [7, ["!=", "=="]],
  [8, ["<", "<=", ">", ">="]],
  [9, ["<<", ">>", ">>>"]],
  [10, ["+", "-", "..."]],
  [11, ["%", "*", "/"]],
];

const PREC = { assign: 0, conditional: 1, unary: 12, postfix: 13 };

module.exports = grammar({
  name: "sourcepawn",

  externals: $ => [
    $._newline,
    // It is never there: a type can go on in the line below, as in `int` over `a, b;`
    $._in_a_type,
    // What is after a directive up to the end of its line, and that end
    $.preproc_arg,
    $._end_of_directive,
    $._end_of_if,
    $._end_of_endif,
    // The branches of an `#if` whose first one opens what it doesn't close
    $.preproc_branches,
    // The one of the parameters of a macro is right after its name
    $._open_parameters,
    $._start_of_text,
    $._text,
    $._end_of_text,
    $._in_a_string,
  ],

  extras: $ => [
    /\s|\\\r?\n/,
    $.comment,
    $.preproc_define,
    $.preproc_directive,
    $.preproc_else,
    $.preproc_endif,
    $.preproc_if,
    $.preproc_include,
  ],

  word: $ => $.identifier,

  supertypes: $ => [$._expression, $._statement],

  inline: $ => [$._name],

  conflicts: $ => [
    [$._signature, $._expression],
    [$.type, $._expression],
    [$.function_definition, $.function_declaration, $._variables],
    [$.expression_statement, $._expression],
    [$.block, $.array],
    [$.tag, $._expression],
    [$.while_statement, $._expression],
    [$.tag, $.enum_entry],
    [$.comma_expression, $.array],
    [$.dimension, $.empty_dimension],
    [$._variables, $.new_expression],
    [$._fields, $._expression],
  ],

  rules: {
    // The text of a macro is read as a file, so any code can be at the top
    source_file: $ => repeat(choice($._declaration, $._statement)),

    // Directives, which can be anywhere

    preproc_directive: $ =>
      seq(field("name", alias(/#[ \t]*[a-z_]+/, $.preproc_name)), optional(alias($.preproc_arg, $.preproc_text)), $._end_of_directive),

    preproc_if: $ => seq(directive("if"), optional(field("condition", $.preproc_arg)), $._end_of_if),

    preproc_else: $ =>
      seq(
        choice(directive("else"), directive("elseif")),
        optional(field("condition", $.preproc_arg)),
        choice($._end_of_directive, $.preproc_branches),
      ),

    preproc_endif: $ => seq(directive("endif"), optional(alias($.preproc_arg, $.preproc_text)), $._end_of_endif),

    // #define A(%1, %2) (%1 + %2)
    preproc_define: $ =>
      seq(
        directive("define"),
        field("name", $.identifier),
        optional(field("parameters", $.preproc_parameters)),
        optional(field("value", $.preproc_arg)),
        $._end_of_directive,
      ),

    preproc_parameters: $ => seq(alias($._open_parameters, "("), list($.macro_parameter), ")"),

    preproc_include: $ =>
      seq(
        choice(directive("include"), directive("tryinclude")),
        field("path", choice($.system_path, alias($.quoted_path, $.string), $.identifier)),
        $._end_of_directive,
      ),

    system_path: _ => /<[^>\n]*>/,

    quoted_path: _ => /"[^"\n]*"/,

    // Declarations

    _declaration: $ =>
      choice(
        $.class,
        $.enum_struct,
        $.funcenum,
        $.functag,
        $.function_declaration,
        $.function_definition,
        $.methodmap,
        $.struct,
        $.typedef,
        $.typeset,
        $.using,
      ),

    using: $ => seq("using", $._expression, $._end),

    // public Action OnA(int b) { }, stock bool:c(d) { }
    function_definition: $ =>
      prec.dynamic(2, seq(repeat($.modifier), $._signature, field("body", $._statement))),

    // forward void OnA(int b); native float operator+(float a, float b) = FloatAdd;
    function_declaration: $ =>
      seq(
        repeat($.modifier),
        choice("builtin", "forward", "native"),
        repeat($.modifier),
        $._signature,
        optional($._alias),
        $._end,
      ),

    _alias: $ => seq("=", field("alias", $.identifier)),

    _signature: $ =>
      seq(
        optional(choice(field("type", $.type), $._tag)),
        field("name", choice($._name, $.operator_name)),
        field("parameters", $.parameters),
      ),

    operator_name: _ =>
      seq(
        "operator",
        choice("!", "!=", "%", "*", "+", "++", "-", "--", "/", "<", "<=", "=", "==", ">", ">=", "~"),
      ),

    modifier: _ => choice("const", "private", "public", "shared", "static", "stock"),

    parameters: $ => seq("(", list(choice($.parameter, $.rest_parameter)), ")"),

    // int a, const char[] b, float &c = 1.0, &Float:d, {Float,_}:e, f[]
    parameter: $ =>
      seq(
        repeat($.modifier),
        choice(seq(field("type", $.type), optional("&")), seq(optional("&"), optional($._tag))),
        field("name", $._name),
        repeat($.dimension),
        optional(seq("=", field("value", $._expression))),
      ),

    rest_parameter: $ => seq(repeat($.modifier), optional(choice(field("type", $.type), $._tag)), "..."),

    // typedef A = function void (int a); typedef B = (int a) -> int; typedef C = int;
    typedef: $ => seq("typedef", field("name", $.identifier), "=", field("type", choice($.function_type, $.type)), $._end),

    typeset: $ =>
      prec.right(
        seq("typeset", field("name", $.identifier), "{", repeat(seq($.function_type, $._end)), "}", optional(";")),
      ),

    function_type: $ =>
      prec.right(
        choice(
          seq("function", field("type", $.type), $._type_parameters),
          seq("(", "function", field("type", $.type), $._type_parameters, ")"),
          seq($._type_parameters, optional(seq("->", field("type", $.type)))),
        ),
      ),

    _type_parameters: $ => field("parameters", alias($.type_parameters, $.parameters)),

    type_parameters: $ => seq("(", list(choice(alias($.type_parameter, $.parameter), $.rest_parameter)), ")"),

    type_parameter: $ =>
      seq(
        repeat($.modifier),
        field("type", $.type),
        optional("&"),
        optional(field("name", $._name)),
        repeat($.dimension),
      ),

    // funcenum A { bool:public(b), public(c, d) }
    funcenum: $ =>
      prec.right(seq("funcenum", field("name", $.identifier), "{", list($.funcenum_member), "}", optional(";"))),

    funcenum_member: $ => seq(optional($._tag), "public", field("parameters", $.parameters)),

    // functag public bool:A(b);
    functag: $ =>
      seq(
        "functag",
        choice(
          seq("public", optional($._tag), field("name", $.identifier)),
          seq(field("name", $.identifier), optional($._tag), "public"),
        ),
        field("parameters", $.parameters),
        $._end,
      ),

    // Types with members

    class: $ => seq("class", field("name", $.identifier), field("body", $.members)),

    enum_struct: $ => seq("enum", "struct", field("name", $.identifier), field("body", $.members)),

    methodmap: $ =>
      prec.right(
        seq(
          "methodmap",
          field("name", $.identifier),
          optional("__nullable__"),
          optional(seq("<", field("inherits", $.identifier))),
          field("body", $.members),
          optional(";"),
        ),
      ),

    struct: $ => prec.right(seq("struct", field("name", $.identifier), field("body", $.members), optional(";"))),

    members: $ =>
      seq(
        "{",
        repeat(
          choice(
            $.field,
            $.property,
            alias($.member_function, $.function_definition),
            alias($.member_native, $.function_declaration),
          ),
        ),
        "}",
      ),

    field: $ =>
      seq(
        repeat($.modifier),
        choice(field("type", $.type), $._tag),
        field("name", $._name),
        repeat($.dimension),
        choice(",", $._end),
      ),

    member_function: $ =>
      seq(
        repeat($.modifier),
        $._member_signature,
        choice(field("body", $.block), seq($._alias, $._end), ";"),
      ),

    member_native: $ =>
      seq(repeat($.modifier), "native", repeat($.modifier), $._member_signature, optional($._alias), $._end),

    _member_signature: $ => choice($._signature, seq("~", field("name", $._name), field("parameters", $.parameters))),

    property: $ =>
      seq(
        repeat($.modifier),
        "property",
        field("type", $.type),
        field("name", $._name),
        "{",
        repeat(choice(alias($.member_function, $.function_definition), alias($.member_native, $.function_declaration))),
        "}",
      ),

    // Types

    type: $ =>
      prec.right(
        seq(
          choice($.primitive_type, $.identifier),
          optional($._in_a_type),
          repeat(alias($.empty_dimension, $.dimension)),
        ),
      ),

    primitive_type: _ =>
      choice("any", "bool", "char", "double", "float", "int", "int16", "int64", "int8", "intptr", "object", "void"),

    dimension: $ => seq("[", optional($._expression), optional("char"), "]"),

    empty_dimension: _ => seq("[", "]"),

    // Float:a and {Float, _}:a
    _tag: $ => field("tag", $.tag),

    tag: $ =>
      choice(
        seq(choice($.primitive_type, $.identifier), token.immediate(":")),
        seq("{", list1(choice($.primitive_type, $.identifier)), "}", ":"),
      ),

    // Statements

    _statement: $ =>
      choice(
        $.block,
        $.break_statement,
        $.continue_statement,
        $.delete_statement,
        $.do_statement,
        $.empty_statement,
        $.enum,
        $.expression_statement,
        $.for_statement,
        $.if_statement,
        $.local_function,
        $.return_statement,
        $.static_assert,
        $.switch_statement,
        $.variable_declaration,
        $.while_statement,
      ),

    _end: $ => choice(";", $._newline),

    block: $ => prec.dynamic(1, seq("{", repeat($._statement), "}")),

    empty_statement: _ => ";",

    // A macro can have a block after it: `LoopClients(i) { }`
    expression_statement: $ => choice(seq($._expressions, $._end), prec.dynamic(-1, seq($.call_expression, $.block))),

    _expressions: $ => choice($._expression, $.comma_expression),

    // int a, b[2] = {1, 2}; new Float:a, b; decl String:c[8]; let d = e;
    variable_declaration: $ => seq($._variables, $._end),

    _variables: $ =>
      seq(
        choice(
          seq(repeat1(choice($.modifier, "decl", "let", "new")), optional(field("type", $.type))),
          field("type", $.type),
        ),
        $.variable,
        repeat(seq(",", optional(field("type", $.type)), $.variable)),
      ),

    variable: $ =>
      seq(
        optional($._tag),
        field("name", $._name),
        repeat($.dimension),
        optional(seq("=", field("value", $._expression))),
      ),

    // enum A { B = 1, C, Float:D[3] }
    enum: $ =>
      prec.right(
        seq(
          "enum",
          optional($._tag),
          optional(field("name", $.identifier)),
          optional(seq("(", $._assigns, $._expression, ")")),
          field("body", $.enum_body),
          optional(";"),
        ),
      ),

    enum_body: $ => seq("{", repeat(seq($.enum_entry, optional(","))), "}"),

    enum_entry: $ =>
      seq(
        optional($._tag),
        field("name", $._name),
        repeat($.dimension),
        optional(seq("=", field("value", $._expression))),
      ),

    local_function: $ => prec(1, seq("function", field("name", $.identifier), $._function_of_code)),

    _function_of_code: $ =>
      seq(field("parameters", $.parameters), optional(seq("->", field("type", $.type))), field("body", $.block)),

    if_statement: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $.parenthesized_expression),
          field("consequence", $._statement),
          optional($.else_clause),
        ),
      ),

    else_clause: $ => seq("else", field("body", $._statement)),

    while_statement: $ =>
      seq(
        "while",
        choice(field("condition", $.parenthesized_expression), seq(field("condition", $._expression), "do")),
        field("body", $._statement),
      ),

    do_statement: $ =>
      seq("do", field("body", $._statement), "while", field("condition", $._expression), $._end),

    for_statement: $ =>
      seq(
        "for",
        "(",
        field("start", optional(choice($._expressions, alias($._variables, $.variable_declaration)))),
        ";",
        field("condition", optional($._expressions)),
        ";",
        field("step", optional($._expressions)),
        ")",
        field("body", $._statement),
      ),

    switch_statement: $ =>
      seq("switch", field("value", $.parenthesized_expression), "{", repeat($.switch_case), "}"),

    switch_case: $ =>
      seq(choice(seq("case", list1($._expression)), "default"), $._colon, field("body", $._statement)),

    _colon: $ => choice(":", alias(token.immediate(":"), ":")),

    break_statement: $ => seq("break", $._end),

    continue_statement: $ => seq("continue", $._end),

    return_statement: $ => seq("return", optional($._expressions), $._end),

    delete_statement: $ => seq("delete", $._expression, $._end),

    static_assert: $ => seq(choice("assert", "static_assert"), $.arguments, $._end),

    // Expressions

    _expression: $ =>
      choice(
        $.array,
        $.assignment_expression,
        $.binary_expression,
        $.boolean,
        $.call_expression,
        $.cast_expression,
        $.character,
        $.conditional_expression,
        $.field_expression,
        $.float,
        $.function_expression,
        $.identifier,
        $.index_expression,
        $.integer,
        $.macro_parameter,
        $.new_expression,
        $.null,
        $.parenthesized_expression,
        $.scoped_name,
        $.string,
        $.this,
        $.unary_expression,
        $.update_expression,
        $.view_as,
      ),

    // A macro can have the names too
    _name: $ => choice($.identifier, $.macro_parameter),

    macro_parameter: _ => /%[0-9]/,

    parenthesized_expression: $ => seq("(", $._expressions, ")"),

    comma_expression: $ => seq($._expression, repeat1(seq(",", $._expression))),

    _assigns: _ =>
      field("operator", choice("%=", "&=", "*=", "+=", "-=", "/=", "<<=", "=", ">>=", ">>>=", "^=", "|=")),

    assignment_expression: $ =>
      prec.right(PREC.assign, seq(field("left", $._expression), $._assigns, field("right", $._expression))),

    conditional_expression: $ =>
      prec.right(
        PREC.conditional,
        seq(
          field("condition", $._expression),
          "?",
          field("consequence", $._expression),
          $._colon,
          field("alternative", $._expression),
        ),
      ),

    binary_expression: $ =>
      choice(
        ...BINARY.map(([precedence, operators]) =>
          prec.left(
            precedence,
            seq(
              field("left", $._expression),
              field("operator", choice(...operators)),
              field("right", $._expression),
            ),
          ),
        ),
      ),

    unary_expression: $ =>
      prec.right(
        PREC.unary,
        seq(field("operator", choice("!", "&", "+", "-", "defined", "sizeof", "~")), field("argument", $._expression)),
      ),

    update_expression: $ =>
      choice(
        prec.right(PREC.unary, seq(field("operator", choice("++", "--")), $._expression)),
        prec.left(PREC.postfix, seq($._expression, field("operator", choice("++", "--")))),
      ),

    // Float:a
    cast_expression: $ => prec.right(PREC.unary, seq($._tag, field("value", $._expression))),

    // view_as<A>(b)
    view_as: $ => seq("view_as", "<", field("type", $.type), ">", field("value", $.parenthesized_expression)),

    call_expression: $ =>
      prec(PREC.postfix, seq(field("function", choice($._expression, $.primitive_type)), field("arguments", $.arguments))),

    arguments: $ => seq("(", list(choice($._expression, $.named_argument, $.rest)), ")"),

    named_argument: $ => seq(".", field("name", $.identifier), "=", field("value", $._expression)),

    rest: _ => "...",

    field_expression: $ => prec(PREC.postfix, seq(field("value", $._expression), ".", field("field", $.identifier))),

    scoped_name: $ => seq(field("scope", $.identifier), "::", field("name", $.identifier)),

    // a[1], a{1}, and the a[] of a `sizeof`
    index_expression: $ =>
      prec(
        PREC.postfix,
        seq(
          field("value", $._expression),
          choice(seq("[", optional(field("index", $._expression)), "]"), seq("{", field("index", $._expression), "}")),
        ),
      ),

    // new A(b), new int[c][d]
    new_expression: $ =>
      prec.right(
        seq(
          "new",
          choice(
            seq(field("type", $.identifier), field("arguments", $.arguments)),
            seq(field("type", choice($.primitive_type, $.identifier)), repeat1($.dimension)),
          ),
        ),
      ),

    function_expression: $ => seq("function", optional(field("name", $.identifier)), $._function_of_code),

    // {1, 2, ...} and {a = 1, b = "c"}
    array: $ => seq("{", list(choice($._expression, $._fields, $.rest)), "}"),

    // In a struct the last one of a branch of an #if has no comma
    _fields: $ => prec.right(seq($.assignment_expression, repeat1($.assignment_expression))),

    // Names and literals

    identifier: _ => /[a-zA-Z_@][\w@]*/,

    this: _ => "this",

    null: _ => "null",

    boolean: _ => choice("false", "true"),

    integer: _ => /[0-9][0-9_]*|0x[0-9a-fA-F_]+|0b[01_]+|0o[0-7_]+/,

    float: _ => /[0-9][0-9_]*\.[0-9_]*([eE][-+]?[0-9]+)?d?|[0-9][0-9_]*([eE][-+]?[0-9]+d?|d)/,

    character: $ => seq("'", choice($.escape_sequence, token.immediate(/[^'\\\n]/)), token.immediate("'")),

    string: $ =>
      choice(
        seq(
          choice('"', '!"'),
          repeat(choice(token.immediate(prec(1, /[^"\\\n]+/)), $.escape_sequence, $._in_a_string)),
          token.immediate('"'),
        ),
        seq($._start_of_text, repeat(choice($._text, $.escape_sequence)), $._end_of_text),
      ),

    escape_sequence: _ => token.immediate(/\\([abefnrtv'"\\%]|x[0-9a-fA-F]{0,8};?|u[0-9a-fA-F]{4}|[0-9]+;?|\r?\n)/),

    comment: _ => token(choice(/\/\/[^\n]*/, /\/\*([^*]|\*+[^*\/])*\*+\//)),
  },
});
