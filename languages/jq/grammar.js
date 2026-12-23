// https://jqlang.org/manual/
// https://github.com/jqlang/jq/blob/master/src/parser.y

const PREC = {
  pipe: 1,
  comma: 2,
  alternative: 3,
  update: 4,
  or: 5,
  and: 6,
  compare: 7,
  add: 8,
  multiply: 9,
  unary: 10,
  postfix: 11,
};

const KEYWORDS = [
  "and",
  "as",
  "break",
  "catch",
  "def",
  "elif",
  "else",
  "end",
  "false",
  "foreach",
  "if",
  "import",
  "include",
  "label",
  "module",
  "null",
  "or",
  "reduce",
  "then",
  "true",
  "try",
];

const list = (item, separator) => seq(item, repeat(seq(separator, item)));

const binary = (left, right) =>
  choice(
    prec.right(PREC.alternative, seq(left, "//", right)),
    ...[
      [PREC.update, "=", "|=", "+=", "-=", "*=", "/=", "%=", "//="],
      [PREC.or, "or"],
      [PREC.and, "and"],
      [PREC.compare, "==", "!=", "<", "<=", ">", ">="],
      [PREC.add, "+", "-"],
      [PREC.multiply, "*", "/", "%"],
    ].map(([level, ...signs]) => prec.left(level, seq(left, choice(...signs), right))),
  );

// The ones of an operator go right in its rule: through one of their own they would lose their precedence.
const query = ($) => choice($._expression, $._with_definition);

module.exports = grammar({
  name: "jq",

  word: $ => $.identifier,

  extras: $ => [/\s/, $.comment],

  rules: {
    program: $ => seq(optional($.moduleheader), repeat($.import_), repeat($.funcdef), optional($._expression)),

    moduleheader: $ => seq("module", query($), ";"),

    import_: $ =>
      choice(
        seq("import", $.string, "as", choice($.identifier, $.variable), optional(query($)), ";"),
        seq("include", $.string, optional(query($)), ";"),
      ),

    funcdef: $ =>
      seq("def", field("name", $.identifier), optional($.funcdefargs), ":", field("body", query($)), ";"),

    funcdefargs: $ => seq("(", list(choice($.identifier, $.variable), ";"), ")"),

    _with_definition: $ => seq($.funcdef, query($)),

    _expression: $ => choice($._term, $.binary, $.comma, $.pipe, $.unary),

    pipe: $ => prec.right(PREC.pipe, seq(choice($._expression, $.binding, $.label), "|", query($))),

    comma: $ => prec.left(PREC.comma, seq($._expression, ",", query($))),

    binary: $ => binary($._expression, query($)),

    unary: $ => prec(PREC.unary, seq("-", query($))),

    binding: $ => prec(PREC.postfix, seq($._term, "as", list($._pattern, "?//"))),

    label: $ => seq("label", $.variable),

    // Patterns
    _pattern: $ => choice($.arraypatterns, $.objectpatterns, $.variable),

    arraypatterns: $ => seq("[", list($._pattern, ","), "]"),

    objectpatterns: $ => seq("{", list($.objectpattern, ","), "}"),

    objectpattern: $ =>
      choice($.variable, seq(choice($._computed_key, $.objectkey, $.string, $.variable), ":", $._pattern)),

    // Terms
    _term: $ =>
      choice(
        $.array,
        $.boolean,
        $.break,
        $.foreach,
        $.format,
        $.function_call,
        $.identity,
        $.if,
        $.index,
        $.null,
        $.number,
        $.object,
        $.optional,
        $.parenthesized,
        $.raw_string,
        $.recurse,
        $.reduce,
        $.string,
        $.try,
        $.variable,
      ),

    identity: _ => ".",

    recurse: _ => "..",

    index: $ =>
      prec(
        PREC.postfix,
        choice(
          seq(optional($._term), ".", choice(alias(token.immediate(/[A-Za-z_]\w*/), $.identifier), $.string)),
          seq($._term, optional("."), $.suffix),
        ),
      ),

    suffix: $ =>
      seq("[", optional(choice(query($), seq(query($), ":", optional(query($))), seq(":", query($)))), "]"),

    optional: $ => prec(PREC.postfix, seq($._term, "?")),

    function_call: $ => prec.right(seq($.funcname, optional($.args))),

    funcname: $ => $.identifier,

    args: $ => seq("(", list(query($), ";"), ")"),

    parenthesized: $ => seq("(", query($), ")"),

    array: $ => seq("[", optional(query($)), "]"),

    break: $ => seq("break", $.variable),

    if: $ =>
      seq(
        "if",
        field("condition", query($)),
        "then",
        field("consequence", query($)),
        repeat($.elif),
        optional($.else),
        "end",
      ),

    elif: $ => seq("elif", field("condition", query($)), "then", field("consequence", query($))),

    else: $ => seq("else", query($)),

    reduce: $ => seq("reduce", $.binding, "(", query($), ";", query($), ")"),

    foreach: $ => seq("foreach", $.binding, "(", list(query($), ";"), ")"),

    try: $ => prec.right(PREC.postfix, seq("try", $._tried, optional($.catch))),

    catch: $ => prec.right(PREC.postfix, seq("catch", $._tried)),

    _tried: $ => choice($._term, $.unary),

    // Objects
    object: $ => seq("{", optional(seq(list($.objectkeyval, ","), optional(","))), "}"),

    objectkeyval: $ =>
      choice(
        $.objectkey,
        $.string,
        $.variable,
        seq(field("key", choice($._computed_key, $.objectkey, $.string, $.variable)), ":", field("value", $.objectval)),
      ),

    objectkey: $ => choice($.identifier, alias(choice(...KEYWORDS), $.identifier)),

    _computed_key: $ => seq("(", query($), ")"),

    // A `,` in it starts the next one.
    objectval: $ => $._value,

    _value: $ =>
      choice($._term, $.unary, alias($._value_binary, $.binary), alias($._value_pipe, $.pipe)),

    _value_binary: $ => binary($._value, $._value),

    _value_pipe: $ => prec.right(PREC.pipe, seq($._value, "|", $._value)),

    // Tokens
    identifier: _ => /([A-Za-z_]\w*::)*[A-Za-z_]\w*/,

    // `$$$$name` is of the builtins of jq
    variable: _ => /\$(\$\$\$)?([A-Za-z_]\w*::)*[A-Za-z_]\w*/,

    null: _ => "null",

    boolean: _ => choice("false", "true"),

    number: _ => /(\d+(\.\d*)?|\.\d+)([eE][+-]?\d+)?|0[xX][0-9a-fA-F]+|0[bB][01]+|0[oO][0-7]+/,

    format: _ => /@[A-Za-z0-9_]+/,

    string: $ =>
      prec.right(
        seq(optional($.format), '"', repeat(choice($.escape_sequence, $.string_content, $.string_interp)), token.immediate('"')),
      ),

    // Of fq, as the numbers that aren't decimal
    raw_string: _ => /`[^`]*`/,

    string_content: _ => token.immediate(prec(1, /[^"\\]+/)),

    escape_sequence: _ => token.immediate(/\\(u[0-9a-fA-F]{4}|[^(u])/),

    string_interp: $ => seq(token.immediate("\\("), query($), ")"),

    comment: _ => token(prec(-1, /#([^\\\n]|\\[^\n]|\\\n)*/)),
  },
});
