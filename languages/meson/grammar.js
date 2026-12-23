// https://mesonbuild.com/Syntax.html#grammar

const PREC = {
  ternary: 1,
  or: 2,
  and: 3,
  compare: 4,
  sum: 5,
  product: 6,
  unary: 7,
  part: 8,
};

const separated = (rule) => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

module.exports = grammar({
  name: "meson",

  extras: $ => [/\s/, /\\\r?\n/, $.comment],

  word: $ => $.identifier,

  conflicts: $ => [],

  rules: {
    source_file: $ => repeat($._statement),

    // Nothing has two expressions one beside the other: a statement ends where the next one starts.
    _statement: $ =>
      choice($._expression, $.assignment, $.break, $.continue, $.foreach, $.if, $.testcase),

    block: $ => repeat1($._statement),

    assignment: $ =>
      seq(field("left", $._expression), field("operator", choice("=", "+=")), field("right", $._expression)),

    if: $ =>
      seq(
        "if",
        field("condition", $._expression),
        field("body", optional($.block)),
        repeat($.elif),
        optional($.else),
        "endif",
      ),

    elif: $ => seq("elif", field("condition", $._expression), field("body", optional($.block))),

    else: $ => seq("else", field("body", optional($.block))),

    foreach: $ =>
      seq(
        "foreach",
        field("item", $.identifier),
        optional(seq(",", field("item", $.identifier))),
        ":",
        field("list", $._expression),
        field("body", optional($.block)),
        "endforeach",
      ),

    break: _ => "break",

    continue: _ => "continue",

    // Only the tests of Meson have it.
    testcase: $ => seq("testcase", $._expression, optional($.block), "endtestcase"),

    // Expressions
    _expression: $ =>
      choice(
        $.array,
        $.boolean,
        $.call,
        $.dictionary,
        $.identifier,
        $.index,
        $.infix,
        $.member,
        $.number,
        $.parenthesized,
        $.string,
        $.ternary,
        $.unary,
      ),

    parenthesized: $ => seq("(", $._expression, ")"),

    ternary: $ =>
      prec.right(
        PREC.ternary,
        seq(
          field("condition", $._expression),
          "?",
          field("consequence", $._expression),
          ":",
          field("alternative", $._expression),
        ),
      ),

    infix: $ =>
      choice(
        ...[
          [PREC.or, "or"],
          [PREC.and, "and"],
          [PREC.compare, "==", "!=", "<", "<=", ">", ">=", "in", seq("not", "in")],
          [PREC.sum, "+", "-"],
          [PREC.product, "*", "/", "%"],
        ].map(([precedence, ...signs]) =>
          prec.left(
            precedence,
            seq(field("left", $._expression), field("operator", choice(...signs)), field("right", $._expression)),
          ),
        ),
      ),

    unary: $ => prec(PREC.unary, seq(field("operator", choice("not", "-")), $._expression)),

    call: $ =>
      prec(
        PREC.part,
        seq(field("function", choice($.identifier, $.member)), field("arguments", $.arguments)),
      ),

    arguments: $ => seq("(", separated(choice($._expression, $.named_argument)), ")"),

    named_argument: $ => seq(field("name", $.identifier), ":", field("value", $._expression)),

    member: $ => prec(PREC.part, seq($._expression, ".", field("name", $.identifier))),

    index: $ => prec(PREC.part, seq($._expression, "[", $._expression, "]")),

    array: $ => seq("[", separated($._expression), "]"),

    dictionary: $ => seq("{", separated($.pair), "}"),

    pair: $ => seq(field("key", $._expression), ":", field("value", $._expression)),

    // Tokens
    identifier: _ => /[A-Za-z_]\w*/,

    boolean: _ => choice("false", "true"),

    number: _ => /0[xX][0-9a-fA-F]+|0[oO][0-7]+|0[bB][01]+|\d+/,

    // 'a', f'a', '''a''', f'''a'''
    string: $ =>
      choice(
        seq(choice("'", "f'"), repeat(choice($._content, $.escape_sequence, $._at)), token.immediate("'")),
        seq(choice("'''", "f'''"), repeat(choice($._long_content, $._at)), token.immediate(prec(2, "'''"))),
      ),

    _content: _ => token.immediate(prec(1, /[^'\\@\n]+/)),

    _long_content: _ => token.immediate(prec(1, /[^'@]+|''?/)),

    escape_sequence: _ =>
      token.immediate(/\\(x[0-9a-fA-F]{2}|u[0-9a-fA-F]{4}|U[0-9a-fA-F]{8}|N\{[^}']+\}|[0-7]{1,3}|.)/),

    // `@0@` and `@name@`, but not the `@` of `a@b.c`
    _at: $ => choice($.placeholder, prec.right(seq($._sign, optional(choice($._name, $._digits))))),

    placeholder: $ =>
      seq(
        $._sign,
        choice(alias($._name, $.identifier), alias($._digits, $.number)),
        $._sign,
      ),

    _sign: _ => token.immediate(prec(1, "@")),

    _name: _ => token.immediate(prec(2, /[A-Za-z_]\w*/)),

    _digits: _ => token.immediate(prec(2, /\d+/)),

    comment: _ => /#.*/,
  },
});
