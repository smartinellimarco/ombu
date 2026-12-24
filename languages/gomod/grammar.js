// inherits: _last_line
module.exports = grammar(upstream, {
  name: "gomod",

  externals: $ => [$._file_end],

  rules: {
    ...last_line(upstream),

    // `module a`
    _identifier: _ => token(choice(/[^\s,\[\]\/()]/, /[^\s,\[\]\/][^\s,\[\]]+/)),
  },
});
