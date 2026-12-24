// inherits: _last_line
module.exports = grammar(upstream, {
  name: "just",

  externals: $ => [$._file_end],

  rules: {
    ...last_line(upstream),

    // #!{{ shebang }}
    shebang_line: ($, original) =>
      choice(original, seq(/( |\t)+/, "#!", $.interpolation, repeat($._recipe_line_choice), $._eol)),
  },
});
