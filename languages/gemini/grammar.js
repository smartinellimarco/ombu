// inherits: _last_line
module.exports = grammar(upstream, {
  name: "gemini",

  externals: $ => [$._file_end],

  rules: last_line(upstream),
});
