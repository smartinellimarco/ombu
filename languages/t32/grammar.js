// inherits: _last_line
module.exports = grammar(upstream, {
  name: "t32",

  externals: ($, original) => [...original, $._file_end],

  rules: {
    // A comment has the end of its line in it, and the last one can have none
    _last_comment: _ => /[ \t]*(;|\/\/)(\\\r?\n|[^\n])*/,

    _last_line: $ => seq(alias($._last_comment, $.comment), $._file_end),

    _filler_line: ($, original) => choice(original, $._last_line),

    _terminator: ($, original) => choice(original, $._last_line, $._file_end),
  },
});
