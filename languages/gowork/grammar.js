// inherits: _last_line
module.exports = grammar(upstream, {
  name: "gowork",

  externals: $ => [$._file_end],

  rules: last_line(upstream),
});
