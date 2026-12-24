// inherits: _last_line
module.exports = grammar(upstream, {
  name: "llvm_mir",

  externals: $ => [$._file_end],

  rules: last_line(upstream),
});
