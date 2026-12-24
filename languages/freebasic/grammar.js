// inherits: _basic

const PROCEDURES = ["sub", "function", "constructor", "destructor", "operator", "property"];

// They go to the end of the line, and a `_` goes on
const directive = (name, ...rest) =>
  seq(alias(token(prec(2, new RegExp(`#[ \\t]*${insensitive(name)}`))), `#${name}`), ...rest);

// `a += 1`, and with a blank inside of it
const ASSIGNMENTS = [
  ...["+", "-", "*", "/", "\\", "^", "&"].map(sign => alias(token(new RegExp(`\\${sign}[ \\t]*=>?`)), `${sign}=`)),
  ...["mod", "shl", "shr", "and", "or", "xor", "eqv", "imp", "andalso", "orelse"].map(word =>
    alias(token(new RegExp(`${insensitive(word)}[ \\t]*=>?`)), `${word}=`),
  ),
];

module.exports = grammar({
  name: "freebasic",
  externals: basic_externals,
  extras: $ => [
    ...basic_extras($),
    $.preproc_call,
    $.preproc_condition,
    $.preproc_define,
    $.preproc_include,
    $.preproc_macro,
  ],
  inline: basic_inline,
  conflicts: $ => [[$.operator_name, $.assignment], [$._argument, $._open], [$.binding, $._open]],
  word: $ => $.identifier,

  rules: {
    ...basic({
      suffix: /[!#]/,
      procedures: PROCEDURES,
      records: ["type", "union"],
      assignments: ["=>", ...ASSIGNMENTS],
      data: $ => $._expression,
      numbered: false,
      tops: ["_macro_value"],
      statements: ["asm_line", "delete_statement", "extern_declaration", "_new_statement", "type_alias", "using_statement"],
      blocks: ["asm_block", "enum_definition", "extern_block", "namespace", "scope_block", "with_block"],
      ends: ["asm", "enum", "extern", "namespace", "scope", "with"],
      postfixes: ["global_expression", "open_expression", "pointer_expression", "type_expression", "with_expression"],
      expressions: ["array", "new_expression", "thread_expression"],
      arguments: ["passed", "type_argument"],
      members: ["access_label", "declaration", "enum_definition", "procedure_declaration", "type_alias", "type_definition"],
      declarations: ["common", "const", "dim", "redim", "static", "var"],
      modifiers: ["abstract", "const", "private", "protected", "public", "static", "virtual"],
      attributes: ["cdecl", "export", "fastcall", "naked", "overload", "override", "pascal", "static", "stdcall", "thiscall"],
    }),

    comment: _ => token(choice(/'[^\r\n]*/, /\/'([^']|'+[^'\/])*'+\//)),

    // Directives

    preproc_include: $ => directive("include", optional(ci("once")), $.string, $._end_of_directive),

    preproc_define: $ =>
      directive(
        "define",
        field("name", $.identifier),
        optional(field("parameters", $.macro_parameters)),
        optional(field("value", choice($.number, $.string, $.preproc_text))),
        $._end_of_directive,
      ),

    // The text of a macro is read as a file, and it can be only a value
    _macro_value: $ => seq($._expression, $._end),

    // #macro a(b) … #endmacro
    preproc_macro: $ =>
      directive(
        "macro",
        field("name", $.identifier),
        optional("?"),
        optional(field("parameters", alias($._spaced_parameters, $.macro_parameters))),
        $._end_of_directive,
        optional(field("value", alias($._macro_body, $.preproc_text))),
        directive("endmacro"),
        $._end_of_directive,
      ),

    macro_parameters: $ => seq(token.immediate("("), $._macro_parameters),

    _spaced_parameters: $ => seq("(", $._macro_parameters),

    _macro_parameters: $ => seq(list(seq($.identifier, optional("..."))), ")"),

    preproc_condition: $ =>
      choice(
        directive("if", $._expression, $._end_of_directive),
        directive("elseif", $._expression, $._end_of_directive),
        ...["ifdef", "ifndef", "elseifdef", "elseifndef"].map(name =>
          directive(name, $.identifier, $._end_of_directive),
        ),
        directive("else", $._end_of_directive),
        directive("endif", $._end_of_directive),
      ),

    preproc_call: $ =>
      choice(
        ...["assert", "cmdline", "dynamic", "error", "inclib", "lang", "libpath", "pragma", "print", "static", "undef"].map(
          name => directive(name, optional($.preproc_text), $._end_of_directive),
        ),
      ),

    // It doesn't end in blanks, and an only number is a number
    preproc_text: _ =>
      token(prec(-1, /([^'"\s]|"[^"\r\n]*"?)(([^'"\r\n]|"[^"\r\n]*"|_[ \t]*\r?\n)*([^'"\s]|"[^"\r\n]*"?))?/)),

    // Types

    typeof_type: $ => seq(ci("typeof"), $.arguments),

    // integer<32>
    sized_type: $ => prec(1, seq(alias($.identifier, $.type_identifier), "<", $.number, ">")),

    procedure_type: $ =>
      prec.right(
        seq(
          any("function", "sub"),
          repeat($._attribute),
          optional(field("parameters", $.parameters)),
          optional(seq(optional(ci("byref")), $._as_type)),
        ),
      ),

    _type_header: $ =>
      choice(
        seq(field("name", choice($._name, $.qualified_name)), repeat($._type_clause)),
        repeat1($._type_clause),
      ),

    _type_clause: $ =>
      choice(
        seq(ci("alias"), $.string),
        seq(ci("extends"), $._type_name),
        seq(ci("field"), "=", $._expression),
      ),

    // type a as integer, type as integer a, b
    type_alias: $ =>
      seq(
        ci("type"),
        choice(
          list1(seq(field("name", choice($._name, $.qualified_name)), optional(seq(ci("alias"), $.string)), $._as_type)),
          seq($._as_type, list1(field("name", $._name))),
        ),
      ),

    access_label: $ => seq(alias($._access_name, $.modifier), ":"),

    enum_definition: $ =>
      seq(
        ci("enum"),
        optional(field("name", $._name)),
        optional(seq(ci("alias"), $.string)),
        optional(ci("explicit")),
        $._end,
        field("body", optional($.enum_body)),
        alias(end_of("enum"), $.end_clause),
      ),

    enum_body: $ =>
      repeat1(
        choice(
          $._blank_line,
          $._colon,
          seq($.enum_entry, repeat(seq(repeat1(","), repeat($._blank_line), $.enum_entry)), optional(","), $._end),
        ),
      ),

    enum_entry: $ => seq(field("name", $._name), optional(seq("=", field("value", $._expression)))),

    // extern import a as integer, and with a macro: extern DLL a as integer
    extern_declaration: $ =>
      seq(
        ci("extern"),
        repeat(any("byref", "import", "shared")),
        optional(choice($._as_type, alias($.identifier, $.modifier))),
        list1(alias($._extern_name, $.declarator)),
      ),

    _extern_name: $ =>
      seq(
        field("name", choice($._name, $.qualified_name)),
        optional($.arguments),
        optional(seq(ci("alias"), $._expression)),
        optional($._as_type),
      ),

    // Blocks

    namespace: $ =>
      seq(
        ci("namespace"),
        optional(field("name", choice($._name, $.qualified_name))),
        optional(seq(ci("alias"), $.string)),
        $._end,
        field("body", optional($.block)),
        alias(end_of("namespace"), $.end_clause),
      ),

    extern_block: $ =>
      seq(
        ci("extern"),
        $.string,
        optional(seq(ci("lib"), $.string)),
        $._end,
        field("body", optional($.block)),
        alias(end_of("extern"), $.end_clause),
      ),

    scope_block: $ =>
      seq(ci("scope"), $._end, field("body", optional($.block)), alias(end_of("scope"), $.end_clause)),

    with_block: $ =>
      seq(
        ci("with"),
        field("value", $._expression),
        $._end,
        field("body", optional($.block)),
        alias(end_of("with"), $.end_clause),
      ),

    asm_block: $ =>
      seq(
        ci("asm"),
        $._end_of_line,
        repeat(choice($._blank_line, $.asm_code)),
        alias(token(prec(1, new RegExp(`${insensitive("end")}[ \\t]+${insensitive("asm")}`))), $.end_clause),
      ),

    asm_line: $ => seq(ci("asm"), $.asm_code),

    asm_code: _ => /[^'\s][^'\r\n]*/,

    // Statements

    using_statement: $ => seq(ci("using"), list1(choice($.identifier, $.qualified_name))),

    delete_statement: $ => seq(ci("delete"), optional(seq("[", "]")), $._expression),

    operator_name: $ =>
      choice(
        seq(
          optional(seq($.identifier, repeat(seq(token.immediate("."), $.identifier)), token.immediate("."))),
          choice(
            ...["+", "-", "*", "/", "\\", "^", "&", "=", "<>", "<", ">", "<=", ">=", "->", "@"],
            ...ASSIGNMENTS,
            ...["mod", "shl", "shr", "and", "or", "xor", "eqv", "imp", "not", "for", "next", "step", "let"].map(ci),
            seq(any("new", "delete"), optional(seq("[", "]"))),
            seq("[", "]"),
            $.identifier,
          ),
        ),
      ),

    // Expressions

    array: $ => seq("{", list($._expression), "}"),

    new_expression: $ =>
      prec.right(
        seq(
          ci("new"),
          optional($.arguments),
          field("type", alias($._plain_type, $.type)),
          optional(choice($.arguments, seq("[", $._expression, "]", optional($.array)))),
        ),
      ),

    _new_statement: $ => prec(1, $.new_expression),

    // type(1, 2), type<point>(1, 2)
    type_expression: $ => seq(ci("type"), optional(seq("<", field("type", $.type), ">")), $.arguments),

    // threadcall a(1)
    thread_expression: $ => seq(ci("threadcall"), $.call_expression),

    pointer_expression: $ =>
      prec(
        POSTFIX,
        seq(field("object", $._postfix), "->", field("member", seq(alias($.identifier, $.member_identifier), optional($.suffix)))),
      ),

    // .a, of its `with`
    with_expression: $ => seq(".", field("member", alias($.identifier, $.member_identifier))),

    // ..a
    global_expression: $ => seq("..", $.identifier),

    // open("a" for input as #1)
    open_expression: $ => seq(ci("open"), "(", $._open, ")"),

    passed: $ => seq(any("byref", "byval"), $._expression),

    // cast(any ptr, a)
    type_argument: $ =>
      choice(
        seq($._postfix, repeat1(any("pointer", "ptr"))),
        // trim(a, any "b")
        prec.right(seq(ci("any"), choice(repeat(any("pointer", "ptr")), $._expression))),
        // Of a macro: test(a, <>, b)
        ...["=", "<>", "<", ">", "<=", ">=", "+", "-", "*", "/", "\\", "^", "&", "@"],
        ...["mod", "shl", "shr", "eqv", "imp", "not", "andalso", "orelse", "let", "new", "delete"].map(ci),
        ...ASSIGNMENTS,
        seq(repeat1(any("const", "signed", "unsigned")), $._postfix, repeat(any("pointer", "ptr"))),
        $.procedure_type,
        $._as_type,
      ),

    string: $ =>
      choice(
        token(choice(/"([^"\r\n]|"")*"?/, /[$]"([^"\r\n]|"")*"?/)),
        seq(
          '!"',
          repeat(choice(alias(token.immediate(prec(1, /([^"\\\r\n]|"")+/)), $.string_content), $.escape_sequence)),
          token.immediate('"'),
        ),
      ),

    escape_sequence: _ => token.immediate(prec(1, /\\(u[0-9a-fA-F]{4}|&?[hH][0-9a-fA-F]{1,2}|&[oO][0-7]{1,3}|&[bB][01]{1,8}|\d{1,3}|[^\r\n])/)),

    number: _ =>
      token(
        choice(
          /\d+([uU]?[lL]{0,2}|[%&!#fFdD])/,
          /(\d+\.\d*|\.\d+)([eEdD][+-]?\d+)?[!#fFdD]?/,
          /\d+[eEdD][+-]?\d+[!#fFdD]?/,
          /&[hH][0-9a-fA-F]+([uU]?[lL]{0,2}|[%&])/,
          /&[oO]?[0-7]+([uU]?[lL]{0,2}|[%&])/,
          /&[bB][01]+([uU]?[lL]{0,2}|[%&])/,
        ),
      ),

    // The last one, since the keywords are read before it. A macro can put together a name: a##b
    identifier: _ => /[a-zA-Z_](\w|##)*[$%]?/,
  },
});
