// The packages and projects of Haskell: https://cabal.readthedocs.io/en/stable/cabal-package-description-file.html
//
// What is inside of what depends on the columns, which the scanner reads. What a value is depends on
// its field, so a line of one is a row of words unless the field is prose.
module.exports = grammar({
  name: "cabal",

  externals: $ => [$._newline, $._continue, $._indent, $._dedent, $.comment, $._recovering],

  extras: $ => [/\s/, $.comment],

  rules: {
    source_file: $ => repeat($._element),

    _element: $ => choice($.field, $.section, $.conditional),

    field: $ =>
      choice(
        seq(
          field("name", alias($._prose_name, $.field_name)),
          ":",
          optional(field("value", $.text)),
          $._newline,
        ),
        seq(field("name", $.field_name), ":", optional(field("value", $.value)), $._newline),
      ),

    _prose_name: _ =>
      /author|category|copyright|description|maintainer|stability|synopsis|x-[a-z0-9_-]+/i,

    field_name: _ => /[A-Za-z0-9_][^\s:"(){},<>=]*/,

    text: $ => choice(seq($.line, repeat($._next_line)), repeat1($._next_line)),

    _next_line: $ => seq($._continue, $.line),

    line: _ => /[^\s][^\n]*/,

    value: $ => choice(seq($._words, repeat($._next_words)), repeat1($._next_words)),

    _next_words: $ => seq($._continue, $._words),

    _words: $ => repeat1(choice($._word, $.sign)),

    _word: $ => choice($.word, $.option, $.number, $.version, $.string, $.url),

    section: $ =>
      seq(
        field("type", alias($.field_name, $.section_type)),
        field("name", repeat($._word)),
        choice($._newline, field("body", $.block)),
      ),

    conditional: $ => seq($.if_clause, repeat($.elif_clause), optional($.else_clause)),

    if_clause: $ => seq("if", field("condition", $.condition), $._body),

    elif_clause: $ => seq("elif", field("condition", $.condition), $._body),

    else_clause: $ => seq("else", $._body),

    _body: $ => choice($._newline, field("body", $.block)),

    block: $ =>
      choice(
        seq($._indent, repeat($._element), $._dedent),
        seq("{", $._indent, repeat($._element), $._dedent, "}", optional($._newline)),
      ),

    condition: $ => $._condition,

    _condition: $ =>
      choice(
        $.call,
        $.boolean,
        $.parenthesized_condition,
        $.not_condition,
        $.binary_condition,
      ),

    call: $ =>
      seq(field("function", alias($.word, $.identifier)), "(", repeat(choice($._word, alias($._operator, $.sign))), ")"),

    boolean: _ => choice("true", "false", "True", "False"),

    parenthesized_condition: $ => seq("(", $._condition, ")"),

    not_condition: $ => prec(3, seq("!", $._condition)),

    binary_condition: $ =>
      choice(prec.left(2, seq($._condition, "&&", $._condition)), prec.left(1, seq($._condition, "||", $._condition))),

    number: _ => /[0-9]+/,

    version: _ => /[0-9]+(\.[0-9]+)*\.([0-9]+|\*)/,

    word: _ => /[^\s,"(){}<>=&|!^:+-][^\s,"(){}<>=&|!^:]*/,

    // `-Wall`, `--flag=1` and, in a project, `+flag`
    option: _ => /[+-][^\s,"<>=(){}][^\s,"]*/,

    string: $ => seq('"', repeat(choice($.escape_sequence, token.immediate(prec(1, /[^"\\\n]+/)))), '"'),

    escape_sequence: _ => token.immediate(/\\[^\n]/),

    url: _ => /[a-z][a-z0-9+]*:\/\/[^\s,]+/,

    sign: $ => choice($._operator, ",", ":", "(", ")", "{", "}", "&&", "||", "&", "|", "!", "=", "+", "-"),

    _operator: _ => choice(">=", "<=", "==", "^>=", ">", "<", "^"),
  },
});
