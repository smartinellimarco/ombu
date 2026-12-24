// inherits: _basic

module.exports = grammar({
  name: "basic",
  externals: basic_externals,
  extras: basic_extras,
  inline: basic_inline,
  word: $ => $.identifier,

  rules: {
    ...basic({
      suffix: /[!#&]/,
      relations: [alias(/=[ \t]*</, "<="), alias(/=[ \t]*>/, ">=")],
      data: $ => choice($.string, alias($._data_number, $.number), $.literal),
    }),

    // An unquoted text goes up to a `,` or a `:`
    literal: _ => /[^,:"'\s]([^,:\r\n]*[^,:\s])?/,

    _data_number: _ => /[+-]?(\d+(\.\d*)?|\.\d+)([eEdD][+-]?\d+)?[%&!#]?/,

    // It can end with its line
    string: _ => /"([^"\r\n]|"")*"?/,

    number: _ =>
      token(
        choice(
          /(\d+(\.\d*)?|\.\d+)([eEdD][+-]?\d+)?[%&!#]?/,
          /&[hH][0-9a-fA-F]+[%&]?/,
          /&[oO]?[0-7]+[%&]?/,
          /&[bB][01]+[%&]?/,
        ),
      ),

    identifier: _ => /[a-zA-Z_]\w*[$%]?/,
  },
});
