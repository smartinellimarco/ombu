// inherits: _last_line
module.exports = grammar(upstream, {
  name: "vimdoc",

  externals: $ => [$._file_end],

  conflicts: ($, original) => original.concat([[$._code]]),

  rules: {
    ...last_line(upstream),

    // A line of code can be as the last one of the file is: ` vim: tw=78`
    codeblock: $ =>
      prec.right(
        seq(
          ">",
          choice(alias(token.immediate(/[a-z0-9]+\n/), $.language), token.immediate(/\n/)),
          alias($._code, $.code),
        ),
      ),
    _code: $ => repeat1(alias(choice($.line_code, prec.dynamic(-1, $.modeline)), $.line)),

    // The last block ends with the file
    help_file: $ =>
      seq(repeat($._blank), repeat($.block), optional(alias($._last_block, $.block)), repeat($.modeline)),

    _last_block: $ => {
      const lines = choice(repeat1($._line_any), repeat1($.line_li), seq(repeat1($._line_any), repeat1($.line_li)));

      return choice(seq(alias($._line_h, $.line), optional(lines)), lines);
    },
  },
});
