// https://docs.xenanetworks.com/projects/xoa-cli/en/latest/index.html
//
// A line is a command to a tester of networks: the port it is for, its name, what it is about, and values.

module.exports = grammar({
  name: "xtc",

  extras: _ => [/[ \t\r\uFEFF]/],

  word: $ => $.identifier,

  rules: {
    source_file: $ => seq(repeat(seq(optional($._line), "\n")), optional($._line)),

    // `<OK>` is what the tester answered
    _line: $ => choice($.command, $.comment, $.template, seq($.command, $.comment)),

    // 0/1 PS_IFG [0] 0x1F
    command: $ =>
      seq(
        optional(field("port", $.port)),
        field("name", $.identifier),
        optional(field("indexes", $.indexes)),
        repeat(field("argument", $._value)),
      ),
    port: _ => token(prec(1, /(\d+|\*)(\/(\d+|\*))+/)),
    indexes: $ => seq("[", optional(seq($._index, repeat(seq(",", $._index)))), "]"),
    _index: $ => choice($.number, $.identifier, $.template, "*"),

    _value: $ =>
      choice(alias($.identifier, $.constant), $.hexadecimal, $.ip_address, $.number, $.query, $.string, $.template),
    query: _ => "?",
    number: _ => /-?\d+(\.\d+)?/,
    ip_address: _ => token(prec(1, /\d+\.\d+\.\d+\.\d+/)),
    hexadecimal: $ => seq(/0[xX][\da-fA-F]*/, repeat(choice(alias($._template_inside, $.template), token.immediate(/[\da-fA-F]+/)))),
    string: _ => /"[^"\n]*"/,

    // <NAME>, which who writes a test gives a value to
    template: _ => /<[\w-]+>/,
    _template_inside: _ => token.immediate(/<[\w-]+>/),

    // PRBS31, LAST2LAST, IPV6
    identifier: _ => /[a-zA-Z_][\w.-]*/,

    // ;Port: 7/1
    comment: $ => seq(";", choice(seq(alias(/[A-Za-z]+[ \t]*:/, $.field), optional($._text)), optional($._text))),
    _text: _ => token(prec(-1, /[^\s][^\n\r]*/)),
  },
});
