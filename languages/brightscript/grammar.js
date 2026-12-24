// https://developer.roku.com/docs/references/brightscript/language/brightscript-language-reference.md and what
// BrighterScript adds: https://github.com/rokucommunity/brighterscript/blob/master/docs/readme.md
//
// Its words can be in capitals, and in two or in one: `End If`, `endif`. A line ends a statement, as `:` does.

const PRECEDENCE = { ternary: 1, or: 2, and: 3, not: 4, compare: 5, shift: 6, add: 7, multiply: 8, sign: 9, power: 10, access: 11 };

const anyCase = (text) =>
  token(new RegExp([...text].map((c) => (c === " " ? "[ \\t]*" : /[a-z]/.test(c) ? `[${c}${c.toUpperCase()}]` : c)).join("")));

const word = (text) => alias(anyCase(text), text);

const list = (rule) => seq(rule, repeat(seq(",", rule)));

const lines = (rule, separator) => [repeat(separator), repeat(seq(rule, repeat1(separator))), optional(rule)];

const block = ($, end) => seq($._end, field("body", optional($.block)), end);

// Words only where they start a statement of BrighterScript: a variable can be `type`.
const NAMES = [
  "alias", "class", "const", "continue", "enum", "import", "interface", "library", "namespace", "new", "type", "typecast",
];

const MODIFIERS = ["optional", "override", "private", "protected", "public"];

module.exports = grammar({
  name: "brightscript",

  extras: $ => [/[ \t\r]/, $.comment],

  word: $ => $.identifier,

  rules: {
    source_file: $ => seq(repeat(choice(seq($._statement, $._separator), $._separator)), optional($._statement)),

    // One or many, with empty lines among them.
    _end: $ => repeat1($._separator),

    _separator: _ => choice(/\n/, ":"),

    block: $ => repeat1(seq($._statement, $._end)),

    _statement: $ =>
      choice(
        $.library_statement,
        $.import_statement,
        $.function_declaration,
        $.class_declaration,
        $.interface_declaration,
        $.enum_declaration,
        $.namespace_declaration,
        $.const_declaration,
        $.type_declaration,
        $.typecast_statement,
        $.annotation,
        $.assignment,
        $.increment,
        $.call,
        $.callfunc_expression,
        $.dim_statement,
        $.print_statement,
        $.if_statement,
        $.for_statement,
        $.for_each_statement,
        $.while_statement,
        $.try_statement,
        $.throw_statement,
        $.return_statement,
        $.exit_statement,
        $.continue_statement,
        $.goto_statement,
        $.label,
        $.stop_statement,
        $.end_statement,
        $.compile_constant,
        $.compile_if,
        $.compile_error,
      ),

    library_statement: $ => seq(word("library"), field("path", $.string)),

    import_statement: $ => seq(word("import"), field("path", $.string)),

    // Declarations

    function_declaration: $ =>
      seq(
        repeat($._modifier),
        $._function_start,
        field("name", $._name),
        $._signature,
        block($, $._function_end),
      ),

    function_expression: $ => seq($._function_start, $._signature, block($, $._function_end)),

    _function_start: _ => choice(word("function"), word("sub")),

    _function_end: _ => choice(word("end function"), word("end sub")),

    _signature: $ => seq(field("parameters", $.parameters), optional($._as_type)),

    parameters: $ => seq("(", ...lines($.parameter, choice(/\n/, ",")), ")"),

    parameter: $ =>
      seq(field("name", $._name), optional(seq("=", field("default", $._expression))), optional($._as_type)),

    _as_type: $ => seq(word("as"), field("type", $.type)),

    type: $ => seq($._type, repeat(seq(word("or"), $._type))),

    _type: $ => prec.right(seq(choice($.path, $._function_start), repeat(seq("[", "]")))),

    // a.b.c
    path: $ => prec.right(seq($._name, repeat(seq(".", $._name)))),

    _modifier: _ => choice(...MODIFIERS.map(word)),

    class_declaration: $ =>
      seq(
        word("class"),
        field("name", $._name),
        optional(seq(word("extends"), field("parent", $.type))),
        $._end,
        field("body", optional($.class_body)),
        word("end class"),
      ),

    class_body: $ =>
      repeat1(seq(choice($.field, $.function_declaration, $.annotation, $.compile_if), $._end)),

    // a as string = "b", and a = [] as string[]
    field: $ =>
      seq(
        repeat($._modifier),
        field("name", $._member_name),
        optional($._as_type),
        optional(seq("=", field("value", $._expression), optional($._as_type))),
      ),

    interface_declaration: $ =>
      seq(
        word("interface"),
        field("name", $._name),
        optional(seq(word("extends"), field("parent", $.type))),
        $._end,
        field("body", optional($.interface_body)),
        word("end interface"),
      ),

    interface_body: $ => repeat1(seq(choice($.field, $.method_signature, $.annotation), $._end)),

    method_signature: $ => seq(repeat($._modifier), $._function_start, field("name", $._name), $._signature),

    enum_declaration: $ =>
      seq(word("enum"), field("name", $._name), $._end, field("body", optional($.enum_body)), word("end enum")),

    enum_body: $ => repeat1(seq(choice($.enum_member, $.annotation), $._end)),

    enum_member: $ => seq(field("name", $._name), optional(seq("=", field("value", $._expression)))),

    namespace_declaration: $ => seq(word("namespace"), field("name", $.path), block($, word("end namespace"))),

    const_declaration: $ => seq(word("const"), field("name", $._name), "=", field("value", $._expression)),

    type_declaration: $ => seq(choice(word("type"), word("alias")), field("name", $._name), "=", field("value", $.type)),

    typecast_statement: $ => seq(word("typecast"), field("name", $._name), $._as_type),

    // @it("adds")
    annotation: $ => prec.right(seq("@", field("name", $.path), optional(field("arguments", $.arguments)))),

    // Statements

    assignment: $ =>
      seq(
        field("left", $._target),
        field("operator", choice("=", "+=", "-=", "*=", "/=", "\\=", "<<=", ">>=")),
        field("right", $._expression),
      ),

    _target: $ => choice($._name, $.member_expression, $.index_expression),

    increment: $ => seq($._target, choice("++", "--")),

    dim_statement: $ => seq(word("dim"), field("name", $._name), "[", list($._expression), "]"),

    print_statement: $ => prec.right(seq(choice(word("print"), "?"), repeat(choice($._expression, ",", ";")))),

    if_statement: $ =>
      seq(
        word("if"),
        field("condition", $._expression),
        optional(word("then")),
        choice(
          $._inline_branches,
          seq(
            $._end,
            field("body", optional($.block)),
            repeat($.else_if_clause),
            optional($.else_clause),
            word("end if"),
          ),
        ),
      ),

    else_if_clause: $ =>
      seq(
        word("else if"),
        field("condition", $._expression),
        optional(word("then")),
        optional($._end),
        field("body", optional($.block)),
      ),

    else_clause: $ => seq(word("else"), optional($._end), field("body", optional($.block))),

    // if a then b() else c()
    _inline_branches: $ =>
      prec.right(
        seq(
          field("body", $.inline_block),
          repeat(alias($._inline_else_if, $.else_if_clause)),
          optional(alias($._inline_else, $.else_clause)),
          optional(word("end if")),
        ),
      ),

    inline_block: $ => prec.right(seq($._statement, repeat(seq(":", $._statement)))),

    _inline_else_if: $ =>
      seq(word("else if"), field("condition", $._expression), optional(word("then")), field("body", $.inline_block)),

    _inline_else: $ => seq(word("else"), field("body", $.inline_block)),

    for_statement: $ =>
      seq(
        word("for"),
        field("variable", $._name),
        "=",
        field("from", $._expression),
        word("to"),
        field("to", $._expression),
        optional(seq(word("step"), field("step", $._expression))),
        block($, $._for_end),
      ),

    for_each_statement: $ =>
      seq(
        word("for each"),
        field("variable", $._name),
        word("in"),
        field("collection", $._expression),
        block($, $._for_end),
      ),

    _for_end: _ => choice(word("end for"), word("next")),

    while_statement: $ => seq(word("while"), field("condition", $._expression), block($, word("end while"))),

    try_statement: $ =>
      seq(word("try"), $._end, field("body", optional($.block)), optional($.catch_clause), word("end try")),

    catch_clause: $ => seq(word("catch"), field("variable", optional($._name)), $._end, field("body", optional($.block))),

    throw_statement: $ => seq(word("throw"), $._expression),

    return_statement: $ => prec.right(seq(word("return"), optional($._expression))),

    exit_statement: _ => choice(word("exit for"), word("exit while")),

    continue_statement: _ => seq(word("continue"), choice(word("for"), word("while"))),

    goto_statement: $ => seq(word("goto"), field("label", $._name)),

    label: $ => seq(field("name", $._name), ":"),

    stop_statement: _ => word("stop"),

    end_statement: _ => word("end"),

    // Conditional compilation

    compile_constant: $ => seq(word("#const"), field("name", $._name), "=", field("value", $._expression)),

    compile_if: $ =>
      seq(
        word("#if"),
        field("condition", $._expression),
        $._end,
        field("body", optional($.block)),
        repeat($.compile_else_if),
        optional($.compile_else),
        word("#end if"),
      ),

    compile_else_if: $ =>
      seq(word("#else if"), field("condition", $._expression), $._end, field("body", optional($.block))),

    compile_else: $ => seq(word("#else"), $._end, field("body", optional($.block))),

    compile_error: $ => seq(word("#error"), optional(alias(/[^\s][^\n]*/, $.message))),

    // Expressions

    _expression: $ =>
      choice(
        $._primary,
        $.function_expression,
        $.new_expression,
        $.unary_expression,
        $.binary_expression,
        $.ternary_expression,
      ),

    // What can have a `.` after it.
    _primary: $ =>
      choice(
        $._name,
        $.string,
        $.template_string,
        $.regex,
        $.integer,
        $.float,
        $.boolean,
        $.invalid,
        $.array,
        $.object,
        $.parenthesized_expression,
        $.member_expression,
        $.attribute_expression,
        $.index_expression,
        $.call,
        $.callfunc_expression,
      ),

    parenthesized_expression: $ => seq("(", repeat(/\n/), $._expression, repeat(/\n/), ")"),

    member_expression: $ =>
      prec.left(
        PRECEDENCE.access,
        seq(field("object", $._primary), choice(".", "?."), field("member", $.identifier)),
      ),

    // The attribute of an XML element.
    attribute_expression: $ =>
      prec.left(
        PRECEDENCE.access,
        seq(field("object", $._primary), choice("@", "?@"), field("attribute", $.identifier)),
      ),

    index_expression: $ =>
      prec.left(
        PRECEDENCE.access,
        seq(field("object", $._primary), choice("[", "?["), list(field("index", $._expression)), "]"),
      ),

    call: $ =>
      prec.left(PRECEDENCE.access, seq(field("function", $._primary), field("arguments", $.arguments))),

    // node@.callfunc(1)
    callfunc_expression: $ =>
      prec.left(
        PRECEDENCE.access,
        seq(field("object", $._primary), "@.", field("function", $.identifier), field("arguments", $.arguments)),
      ),

    arguments: $ => seq(choice("(", "?("), ...lines($._expression, choice(/\n/, ",")), ")"),

    new_expression: $ => prec(1, seq(word("new"), field("class", $.path), field("arguments", $.arguments))),

    unary_expression: $ =>
      choice(
        prec(PRECEDENCE.not, seq(word("not"), $._expression)),
        prec(PRECEDENCE.sign, seq(choice("-", "+"), $._expression)),
      ),

    binary_expression: $ =>
      choice(
        ...[
          [PRECEDENCE.or, choice(word("or"), "??")],
          [PRECEDENCE.and, word("and")],
          [PRECEDENCE.compare, choice("=", "<>", "<", ">", "<=", ">=")],
          [PRECEDENCE.shift, choice("<<", ">>")],
          [PRECEDENCE.add, choice("+", "-")],
          [PRECEDENCE.multiply, choice("*", "/", "\\", word("mod"))],
          [PRECEDENCE.power, "^"],
        ].map(([level, operator]) =>
          prec.left(level, seq(field("left", $._expression), field("operator", operator), field("right", $._expression))),
        ),
      ),

    ternary_expression: $ =>
      prec.right(
        PRECEDENCE.ternary,
        seq(
          field("condition", $._expression),
          "?",
          repeat(/\n/),
          field("yes", $._expression),
          repeat(/\n/),
          ":",
          repeat(/\n/),
          field("no", $._expression),
        ),
      ),

    array: $ => seq("[", ...lines($._expression, choice(/\n/, ",")), "]"),

    object: $ => seq("{", ...lines($.pair, choice(/\n/, ",", ":")), "}"),

    pair: $ => seq(field("key", choice($.identifier, $.string)), ":", field("value", $._expression)),

    string: $ => seq('"', repeat(choice(alias(token.immediate(prec(1, /[^"\n]+/)), $.string_content), $.escape_sequence)), token.immediate('"')),

    escape_sequence: _ => token.immediate('""'),

    template_string: $ =>
      prec(1, seq(
        field("tag", optional($.identifier)),
        "`",
        repeat(
          choice(
            alias(choice(token.immediate(prec(1, /[^`$\\]+/)), token.immediate("$")), $.string_content),
            alias(token.immediate(/\\[^\n]/), $.escape_sequence),
            $.interpolation,
          ),
        ),
        token.immediate("`"),
      )),

    interpolation: $ => seq(token.immediate("${"), $._expression, "}"),

    regex: _ => token(prec(1, /\/([^\/\\\n* ]|\\[^\n])([^\/\\\n]|\\[^\n])*\/[a-z]+/)),

    integer: _ => token(choice(/\d+[%&]?/, /&[hH][0-9a-fA-F]+&?/)),

    float: _ => token(/(\d+\.\d*|\.\d+)([eEdD][+-]?\d+)?[!#]?|\d+([eEdD][+-]?\d+[!#]?|[!#])/),

    boolean: _ => choice(word("true"), word("false")),

    invalid: _ => word("invalid"),

    _name: $ => choice($._member_name, ...MODIFIERS.map((name) => alias(anyCase(name), $.identifier))),

    _member_name: $ => choice($.identifier, ...NAMES.map((name) => alias(anyCase(name), $.identifier))),

    comment: _ => token(choice(/'[^\n]*/, /[rR][eE][mM]([ \t][^\n]*)?/)),

    identifier: _ => /[A-Za-z_][A-Za-z0-9_]*[$%!#&]?/,
  },
});
