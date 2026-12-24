// inherits: _last_line
module.exports = grammar(upstream, {
  name: "qmldir",

  externals: $ => [$._file_end],

  rules: {
    ...last_line(upstream),

    comment: _ => /#[^\n]*/,
  },
});
