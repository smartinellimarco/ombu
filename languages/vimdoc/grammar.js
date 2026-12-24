// inherits: _last_line
module.exports = grammar(upstream, {
  name: "vimdoc",

  externals: $ => [$._file_end],

  rules: {
    ...last_line(upstream),

    // The last block ends with the file
    help_file: $ =>
      seq(repeat($._blank), repeat($.block), optional(alias($._last_block, $.block)), repeat($.modeline)),

    _last_block: $ => {
      const lines = choice(repeat1($._line_any), repeat1($.line_li), seq(repeat1($._line_any), repeat1($.line_li)));

      return choice(seq(alias($._line_h, $.line), optional(lines)), lines);
    },
  },
});
