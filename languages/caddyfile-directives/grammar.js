// inherits: _caddyfile
// Rows with no site around them, as the documentation shows them.

module.exports = grammar({
  name: "caddyfile_directives",

  externals: caddyfile_externals,
  extras: caddyfile_extras,

  rules: {
    source_file: $ =>
      seq(repeat($._newline), optional(seq(sep1($._row, repeat1($._newline)), repeat($._newline)))),

    ...caddyfile_rows,
  },
});
