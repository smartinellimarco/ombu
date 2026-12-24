// https://github.com/ccrma/chuck/blob/main/src/core/chuck.y
const list1 = rule => seq(rule, repeat(seq(",", rule)));

const list = rule => optional(list1(rule));

// The signs of two sides, from what binds the least
const BINARY = [
  ["||"],
  ["&&"],
  ["|"],
  ["^"],
  ["&"],
  ["==", "!="],
  ["<", ">", "<=", ">="],
  ["<<", ">>"],
  ["+", "-"],
  ["*", "/", "%"],
  ["~"],
];

const CHUCK = ["=>", "@=>", "+=>", "-=>", "*=>", "/=>", "%=>", "&=>", "|=>", "^=>", ">>=>", "<<=>", "=<", "!=>", "=^", "=v"];

const ARROW = ["->", "<-", "-->", "<--", "--<", ">--"];

const PREC = {
  chuck: 1,
  arrow: 2,
  declaration: 3,
  conditional: 4,
  binary: 5,
  cast: 20,
  unary: 21,
  duration: 22,
  postfix: 23,
};

module.exports = grammar({
  name: "chuck",

  extras: $ => [/\s/, $.comment],

  word: $ => $.identifier,

  supertypes: $ => [$._definition, $._statement, $._expression],

  rules: {
    program: $ => repeat(choice($._definition, $._statement)),

    comment: _ => token(choice(/\/\/[^\n]*/, /\/\*[^*]*\*+([^/*][^*]*\*+)*\//)),

    // Definitions

    _definition: $ => choice($.class_definition, $.function_definition, $.interface_definition),

    class_definition: $ =>
      seq(
        optional(choice("private", "public")),
        "class",
        field("name", $.identifier),
        optional($.extends),
        optional($.implements),
        optional($.extends),
        field("body", $.class_body),
      ),

    interface_definition: $ =>
      seq(
        optional(choice("private", "public")),
        "interface",
        field("name", $.identifier),
        optional($.extends),
        field("body", $.class_body),
      ),

    extends: $ => seq("extends", list1($.type)),
    implements: $ => seq("implements", list1($.type)),

    class_body: $ => seq("{", repeat(choice($._definition, $._statement)), "}"),

    function_definition: $ =>
      seq(
        choice("fun", "function", "private", "protected", "public"),
        repeat(choice("pure", "static")),
        choice(
          seq(field("name", choice("@construct", "@destruct")), field("parameters", $.parameters)),
          seq(
            optional($._gives),
            field("name", $.identifier),
            field("parameters", $.parameters),
          ),
          // fun int @operator =>(A a, B b), and with the sign after what it takes
          seq(
            $._gives,
            "@operator",
            choice(
              seq(
                field("name", choice($.operator, alias($._operator_in_parentheses, $.operator))),
                field("parameters", $.parameters),
              ),
              seq(
                field("parameters", $.parameters),
                field("name", choice($.operator, alias($._operator_in_parentheses, $.operator))),
              ),
            ),
          ),
        ),
        choice(field("body", $.block), ";"),
      ),

    parameters: $ => seq("(", list($.parameter), ")"),
    parameter: $ => seq(field("type", $.type), $._declarator),

    operator: _ => choice(...BINARY.flat(), ...CHUCK, ...ARROW, "=", "!", "++", "--", "$", "@@", "::"),
    _operator_in_parentheses: $ => seq("(", $.operator, ")"),

    // int[], what a function gives
    _gives: $ => seq(field("type", $.type), repeat($.empty_dimension)),

    // A, A @, <A.B> @
    type: $ =>
      seq(
        choice($.identifier, seq("<", $.identifier, repeat(seq(".", $.identifier)), ">")),
        optional("@"),
      ),

    empty_dimension: _ => seq("[", "]"),

    // Statements

    _statement: $ =>
      choice(
        $.block,
        $.break_statement,
        $.continue_statement,
        $.do_statement,
        $.doc_statement,
        $.empty_statement,
        $.example_statement,
        $.expression_statement,
        $.for_each_statement,
        $.for_statement,
        $.if_statement,
        $.import_statement,
        $.repeat_statement,
        $.return_statement,
        $.until_statement,
        $.while_statement,
      ),

    block: $ => seq("{", repeat($._statement), "}"),

    empty_statement: _ => ";",
    expression_statement: $ => seq($._expressions, ";"),
    break_statement: _ => seq("break", ";"),
    continue_statement: _ => seq("continue", ";"),
    return_statement: $ => seq("return", optional($._expressions), ";"),

    if_statement: $ =>
      prec.right(
        seq(
          "if",
          field("condition", $.condition),
          field("consequence", $._statement),
          optional(seq("else", field("alternative", $._statement))),
        ),
      ),

    while_statement: $ => seq("while", field("condition", $.condition), field("body", $._statement)),
    until_statement: $ => seq("until", field("condition", $.condition), field("body", $._statement)),
    repeat_statement: $ => seq("repeat", field("condition", $.condition), field("body", $._statement)),

    do_statement: $ =>
      seq(
        "do",
        field("body", $._statement),
        choice("until", "while"),
        field("condition", $.condition),
        ";",
      ),

    condition: $ => seq("(", $._expressions, ")"),

    for_statement: $ =>
      seq(
        "for",
        "(",
        field("start", choice($.empty_statement, $.expression_statement)),
        field("condition", choice($.empty_statement, $.expression_statement)),
        optional(field("update", $._expressions)),
        ")",
        field("body", $._statement),
      ),

    for_each_statement: $ =>
      seq(
        "for",
        "(",
        field("left", $._expression),
        ":",
        field("right", $._expression),
        ")",
        field("body", $._statement),
      ),

    import_statement: $ => prec.right(seq("@import", $._strings, optional(";"))),
    doc_statement: $ => prec.right(seq("@doc", $._strings, optional(";"))),
    example_statement: $ => prec.right(seq("@example", $._strings, optional(";"))),
    _strings: $ =>
      choice($.string, seq("[", list($.string), "]"), seq("{", list($.string), "}")),

    // Expressions

    _expressions: $ => list1($._expression),

    _expression: $ =>
      choice(
        $.array,
        $.binary_expression,
        $.call_expression,
        $.cast_expression,
        $.character,
        $.chuck_expression,
        $.complex,
        $.conditional_expression,
        $.declaration,
        $.duration,
        $.float,
        $.identifier,
        $.integer,
        $.member_expression,
        $.new_expression,
        $.parenthesized_expression,
        $.polar,
        $.print_expression,
        $.string,
        $.subscript_expression,
        $.unary_expression,
        $.update_expression,
        $.vector,
      ),

    // a => b => c
    chuck_expression: $ =>
      choice(
        prec.left(
          PREC.chuck,
          seq(
            field("left", $._expression),
            field("operator", choice(...CHUCK)),
            field("right", $._expression),
          ),
        ),
        prec.left(
          PREC.arrow,
          seq(
            field("left", $._expression),
            field("operator", choice(...ARROW)),
            field("right", $._expression),
          ),
        ),
      ),

    declaration: $ =>
      prec.right(
        PREC.declaration,
        seq(
          repeat(choice("const", "external", "global", "static")),
          field("type", $.type),
          list1(prec(PREC.declaration, $.declarator)),
        ),
      ),

    declarator: $ => prec.right(PREC.postfix, $._declarator),
    _declarator: $ =>
      prec.right(
        PREC.postfix,
        seq(
          field("name", $.identifier),
          optional(field("arguments", $.arguments)),
          optional($._dimensions),
        ),
      ),

    _dimensions: $ =>
      prec.right(PREC.postfix, seq(choice($.dimension, $.empty_dimension), optional($._dimensions))),
    dimension: $ => seq("[", list1($._expression), optional(","), "]"),

    conditional_expression: $ =>
      prec.right(
        PREC.conditional,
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
        ...BINARY.map((signs, i) =>
          prec.left(
            PREC.binary + i,
            seq(
              field("left", $._expression),
              field("operator", choice(...signs)),
              field("right", $._expression),
            ),
          ),
        ),
      ),

    cast_expression: $ =>
      prec.left(PREC.cast, seq(field("value", $._expression), "$", field("type", $.type))),

    unary_expression: $ =>
      prec.right(
        PREC.unary,
        seq(
          field("operator", choice("+", "-", "~", "!", "*", "=v", "typeof", "sizeof", seq("spork", "~"))),
          field("argument", $._expression),
        ),
      ),

    update_expression: $ =>
      choice(
        prec.right(PREC.unary, seq(choice("++", "--"), $._expression)),
        prec.left(PREC.postfix, seq($._expression, choice("++", "--"))),
      ),

    new_expression: $ =>
      prec.right(
        PREC.postfix,
        seq(
          "new",
          field("type", $.type),
          optional(field("arguments", $.arguments)),
          optional($._dimensions),
        ),
      ),

    // 2::second
    duration: $ =>
      prec.left(PREC.duration, seq(field("value", $._expression), "::", field("unit", $._expression))),

    call_expression: $ =>
      prec(PREC.postfix, seq(field("function", $._expression), field("arguments", $.arguments))),
    arguments: $ => seq("(", list($._expression), ")"),

    member_expression: $ =>
      prec(PREC.postfix, seq(field("object", $._expression), ".", field("property", $.identifier))),

    subscript_expression: $ =>
      prec.left(PREC.postfix, seq(field("object", $._expression), $.dimension)),

    parenthesized_expression: $ => seq("(", optional($._expressions), ")"),
    print_expression: $ => seq("<<<", $._expressions, ">>>"),

    array: $ => seq("[", list1($._expression), optional(","), "]"),
    complex: $ => seq("#(", $._expressions, ")"),
    polar: $ => seq("%(", $._expressions, ")"),
    vector: $ => seq("@(", $._expressions, ")"),

    // Words

    identifier: _ => /[A-Za-z_][A-Za-z0-9_]*/,

    integer: _ => token(choice(/\d+[uUlL]*/, /0[cC][0-7]+[uUlL]*/, /0[xX][0-9a-fA-F]+[uUlL]*/)),

    float: _ =>
      token(
        choice(
          /\d+[eE][+-]?\d+[flFL]?/,
          /(\d*\.\d+|\d+\.)([eE][+-]?\d+)?[flFL]?/,
          /0[xX]([0-9a-fA-F]*\.[0-9a-fA-F]+|[0-9a-fA-F]+\.?)[pP][-+]?\d+[flFL]?/,
        ),
      ),

    character: $ =>
      seq("'", repeat(choice(token.immediate(prec(1, /[^'\\]+/)), $.escape_sequence)), "'"),

    string: $ =>
      choice(
        seq('"', repeat(choice(token.immediate(prec(1, /[^"\\]+/)), $.escape_sequence)), '"'),
        seq("`", repeat(choice(token.immediate(prec(1, /[^`\\]+/)), $.escape_sequence)), "`"),
      ),

    escape_sequence: _ => token.immediate(/\\([0-7]{1,3}|[xX][0-9a-fA-F]+|u[0-9a-fA-F]{4}|.|\n)/),
  },
});
