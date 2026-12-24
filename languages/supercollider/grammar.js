// https://doc.sccode.org/Reference/Syntax-Shortcuts.html
// https://github.com/supercollider/supercollider/blob/develop/lang/LangSource/Bison/lang11d

const list = (rule, separator = ",") => optional(list1(rule, separator));

const list1 = (rule, separator = ",") => seq(rule, repeat(seq(separator, rule)), optional(separator));

const PREC = { assign: 1, binary: 2, unary: 3, call: 4 };

module.exports = grammar({
  name: "supercollider",

  externals: $ => [
    $.block_comment,
    $._newline,
    // It is never there: where it can go there are no comments
    $._in_a_string,
  ],

  extras: $ => [/\s/, $.line_comment, $.block_comment],

  word: $ => $.identifier,

  supertypes: $ => [$._expression],

  conflicts: $ => [
    [$._item, $._range],
    [$.class_definition, $._expression],
    [$.class_body, $.function],
    [$.class_variable, $.variable],
    [$.method_definition, $._expression],
    [$.method_definition, $._arguments],
    [$._statement, $._inner_sequence],
  ],

  rules: {
    // A file of code is run by pieces: a line where nothing is open ends what it says
    source_file: $ =>
      repeat(
        choice(
          $.class_definition,
          $.class_extension,
          $.variable_declaration,
          seq(choice($._expression, $.return_statement), choice(";", $._newline)),
          ";",
        ),
      ),

    // Classes

    // At the top `A { }` can be a call too
    class_definition: $ =>
      prec.dynamic(
        1,
        seq(
          field("name", $.class),
          optional(seq("[", optional($.identifier), "]")),
          optional(seq(":", field("superclass", $.class))),
          field("body", $.class_body),
        ),
      ),

    class_extension: $ => seq("+", field("name", $.class), field("body", $.class_body)),

    class_body: $ => seq("{", repeat(choice($.class_variables, $.method_definition)), "}"),

    class_variables: $ => seq(choice("classvar", "const", "var"), list1($.class_variable), ";"),

    class_variable: $ =>
      seq(
        optional(choice("<", "<>", ">")),
        field("name", choice($.identifier, alias($.class, $.identifier))),
        optional(seq("=", field("value", $._expression))),
      ),

    // *new { |a| ^super.new }
    method_definition: $ =>
      seq(optional("*"), field("name", choice($.identifier, $.operator, alias(choice("*", "+", "-", "<", "<>", ">", "|"), $.operator))), field("body", $.function)),

    // Functions

    function: $ =>
      seq(
        choice("#{", "{"),
        optional($.parameters),
        optional(choice($._primitive, $._sequence)),
        "}",
      ),

    parameters: $ =>
      choice(
        seq("arg", repeat(seq(choice(alias($._open_parameter, $.parameter), $.rest_parameter), optional(","))), ";"),
        seq("|", repeat(seq($._parameter, optional(","))), "|"),
      ),

    _parameter: $ => choice($.parameter, $.rest_parameter),

    parameter: $ =>
      seq(field("name", $.identifier), optional(seq(optional("="), field("value", $._default)))),

    // The value of one that ends in a `;` is any
    _open_parameter: $ =>
      seq(
        field("name", $.identifier),
        optional(choice(seq("=", field("value", $._expression)), field("value", $.parenthesized_expression))),
      ),

    _default: $ => choice($._literal, $.array, $.parenthesized_expression, $.negative),

    negative: $ => seq("-", $._number),

    rest_parameter: $ => seq("...", $.identifier),

    primitive: _ => /_[a-zA-Z]\w*/,

    _primitive: $ => seq($.primitive, optional(";")),

    // The `;` before a `^` can be missing
    _sequence: $ =>
      choice(
        seq(list1($._statement, ";"), optional($._last)),
        $._last,
      ),

    _statement: $ => seq(optional($._primitive), choice($._expression, $._variables)),

    _last: $ => seq(optional($._primitive), $.return_statement, repeat(";")),

    variable_declaration: $ => seq($._variables, ";"),

    _variables: $ => seq("var", $.variable, repeat(seq(",", $.variable))),

    variable: $ =>
      seq(
        field("name", $.identifier),
        optional(choice(seq("=", field("value", $._expression)), field("value", $.parenthesized_expression))),
      ),

    return_statement: $ => seq("^", $._expression),

    // Expressions

    _expression: $ =>
      choice(
        $._literal,
        $.array,
        $.assignment,
        $.binary_expression,
        $.call_expression,
        $.class,
        $.curry,
        $.environment_variable,
        $.event,
        $.function,
        $.generator,
        $.identifier,
        $.index_expression,
        $.multiple_assignment,
        $.parenthesized_expression,
        $.range,
        $.reference,
        $.self,
        $.unary_expression,
      ),

    self: _ =>
      choice(
        "super",
        "this",
        "thisFunction",
        "thisFunctionDef",
        "thisMethod",
        "thisProcess",
        "thisThread",
      ),

    curry: _ => "_",

    environment_variable: $ => seq("~", token.immediate(/[a-zA-Z_]\w*/)),

    reference: $ => prec(PREC.unary, seq("`", $._expression)),

    unary_expression: $ => prec(PREC.unary, seq("-", $._expression)),

    // Every operator has the same precedence. `a max: b` is one too, and `a +.s b` has an adverb
    binary_expression: $ =>
      prec.left(
        PREC.binary,
        seq(
          field("left", $._expression),
          field("operator", choice($.operator, $.key, alias(choice("*", "+", "-", "<", "<>", ">", "|"), $.operator))),
          optional(seq(token.immediate("."), choice($.identifier, $.integer, $.parenthesized_expression))),
          field("right", $._expression),
        ),
      ),

    operator: _ =>
      token(
        choice(
          /[!@%&*+|<>?-][!@%&*+=|<>?\/-]+|[!@%&?\/]/,
          /\/[!@%&+=|<>?-][!@%&*+=|<>?\/-]*/,
          /=[!@%&*+=|<>?\/]+/,
        ),
      ),

    assignment: $ =>
      prec.right(
        PREC.assign,
        seq(field("left", $._expression), "=", field("right", $._expression)),
      ),

    // #a, b ...c = d
    multiple_assignment: $ =>
      prec.right(
        PREC.assign,
        seq(
          "#",
          list1($._target),
          optional(seq("...", $._target)),
          "=",
          field("right", $._expression),
        ),
      ),

    _target: $ => choice($.environment_variable, $.identifier),

    // a(b) { c }, a.b(c) { d }, a { b }, A(b), a.(b)
    call_expression: $ =>
      prec.right(
        PREC.call,
        choice(
          seq(field("function", choice($.class, $.identifier)), $._arguments),
          seq(
            field("receiver", $._expression),
            ".",
            choice(
              seq(field("method", choice($.identifier, alias($.class, $.identifier))), optional($._arguments)),
              $._arguments,
            ),
          ),
          seq("(", field("function", choice($.operator, $.key)), ")", $._arguments),
        ),
      ),

    _arguments: $ =>
      prec.right(choice(seq(field("arguments", $.arguments), repeat(field("argument", $.function))), repeat1(field("argument", $.function)))),

    arguments: $ => seq("(", list($._argument), ")"),

    _argument: $ => choice($._item, $.spread, $.keyword_argument),

    keyword_argument: $ => seq(field("name", $.key), field("value", $._item)),

    spread: $ => seq("*", $._expression),

    // What goes in a list can be a sequence, whose last one is its value
    _item: $ => choice($._expression, alias($._inner_sequence, $.sequence)),

    _inner_sequence: $ => seq(choice($._expression, $._variables), repeat1(prec.right(seq(";", optional($._expression))))),

    index_expression: $ =>
      prec(
        PREC.call,
        seq(field("value", $._expression), optional("."), "[", choice(list1($._item), $._range), "]"),
      ),

    parenthesized_expression: $ => seq("(", $._sequence, ")"),

    // (a: 1, \b: 2)
    event: $ => seq("(", list($.entry), ")"),

    entry: $ =>
      choice(
        seq(field("key", $.key), field("value", $._item)),
        seq(field("key", $._item), ":", field("value", $._item)),
      ),

    // [1, 2], #[a, b], Set[1], [a: 1]
    array: $ =>
      prec(PREC.call, seq(optional("#"), optional(field("class", $.class)), "[", choice(list(choice($._item, $.entry)), $._range), "]")),

    // (1, 3..9), (:1..)
    range: $ => seq("(", optional(":"), $._range, ")"),

    _range: $ =>
      choice(
        seq($._expression, optional(seq(",", $._expression)), "..", optional($._expression)),
        seq("..", $._expression),
      ),

    // {: a, a <- b, c }
    generator: $ =>
      seq(choice("{:", "{;"), $._item, repeat(seq(",", $._qualifier)), "}"),

    _qualifier: $ =>
      choice($._expression, seq("var", $.variable), $.clause, seq("::", $._expression), seq(":", "while", $._expression)),

    clause: $ => seq(field("name", $.identifier), "<-", field("value", $._expression)),

    // Names

    key: _ => /[a-zA-Z_]\w*:/,

    identifier: _ => /[a-z]\w*/,

    class: _ => /[A-Z]\w*/,

    // Literals

    _literal: $ => choice($._number, $.boolean, $.character, $.nil, $.string, $.symbol),

    _number: $ => choice($.constant, $.float, $.integer),

    constant: _ => choice("inf", "pi"),

    // 16rFF, 0xFF, 1_000, and the 4s of a fourth sharp
    integer: _ => /[0-9][0-9_]*|0x[0-9a-fA-F]+|[0-9]+r[0-9a-zA-Z]+/,

    float: _ =>
      /[0-9][0-9_]*\.[0-9][0-9_]*([eE][-+]?[0-9]+)?|[0-9]+[eE][-+]?[0-9]+|[0-9]+r[0-9a-zA-Z]+\.[0-9A-Z]+|[0-9]+(s+|b+|[sb][0-9]+)|[0-9]+(\.[0-9]+)?pi/,

    boolean: _ => choice("false", "true"),

    nil: _ => "nil",

    character: _ => /\$(\\.|[^\\])/,

    symbol: $ =>
      choice(
        /\\\w*/,
        seq(
          "'",
          repeat(choice(token.immediate(prec(1, /[^'\\]+/)), $.escape_sequence, $._in_a_string)),
          token.immediate("'"),
        ),
      ),

    string: $ =>
      prec.right(
        repeat1(
          seq(
            '"',
            repeat(choice(token.immediate(prec(1, /[^"\\]+/)), $.escape_sequence, $._in_a_string)),
            token.immediate('"'),
          ),
        ),
      ),

    escape_sequence: _ => token.immediate(/\\(.|\n)/),

    line_comment: _ => /\/\/[^\n]*/,
  },
});
