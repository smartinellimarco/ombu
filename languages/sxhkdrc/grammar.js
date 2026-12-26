// inherits: _last_line
module.exports = grammar(upstream, {
  name: "sxhkdrc",

  externals: $ => [$._file_end],

  rules: {
    ...last_line(upstream),

    // A `\` goes on with one line, which can be blank.
    command: _ => choice(/[^;\n].*/, seq(repeat1(/[^;\n].*\\\n[ \t]*/), optional(/[^;\n].*/))),
  },
});
