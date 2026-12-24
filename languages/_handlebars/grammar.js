// https://handlebarsjs.com/guide/expressions.html
//
// What is between the braces of a mustache

const NAME = /[^\s!"#%&'()*+,.\/;<=>@\[\\\]^`{|}~]+/;

const invocation = {
  extras: _ => [/\s/],

  word: $ => $.identifier,

  supertypes: $ => [$._expression],

  rules: {
    _invocation: $ => choice($._expression, $.call_expression),

    call_expression: $ => seq(field("function", $._expression), $._arguments),

    _arguments: $ => repeat1(choice(field("argument", $._expression), $.hash_pair)),

    hash_pair: $ => seq(field("key", $.identifier), token.immediate("="), field("value", $._expression)),

    _expression: $ =>
      choice(
        $.boolean,
        $.data,
        $.identifier,
        $.null,
        $.number,
        $.path_expression,
        $.string,
        $.sub_expression,
        $.this,
        $.undefined,
      ),

    sub_expression: $ => seq("(", $._invocation, ")"),

    // a.b, a/b, ../a, ./a, this.[a b]
    path_expression: $ =>
      seq(
        choice(
          seq(
            choice($.data, $.identifier, $.string, $.sub_expression, $.this),
            $._separator,
            $._segment,
          ),
          ".",
          "..",
          alias($._bracketed, $.identifier),
        ),
        repeat(seq($._separator, $._segment)),
      ),

    _segment: $ => choice("..", $.identifier, $.this, alias($._bracketed, $.identifier)),

    _separator: _ => choice(token.immediate("."), token.immediate("/"), token.immediate(".#")),

    _bracketed: _ => /\[(\\\]|[^\]])*\]/,

    data: _ => token(seq("@", NAME)),

    this: _ => "this",

    string: $ =>
      choice(
        seq('"', repeat(choice(token.immediate(prec(1, /[^"\\]+|\\/)), $.escape_sequence)), token.immediate('"')),
        seq("'", repeat(choice(token.immediate(prec(1, /[^'\\]+|\\/)), $.escape_sequence)), token.immediate("'")),
      ),

    escape_sequence: _ => token.immediate(prec(2, /\\["']/)),

    number: _ => token(prec(1, /-?[0-9]+(\.[0-9]+)?/)),

    boolean: _ => choice("false", "true"),

    null: _ => "null",

    undefined: _ => "undefined",

    identifier: _ => NAME,
  },
};
