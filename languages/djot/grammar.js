// inherits: _last_line
module.exports = grammar(upstream, {
  name: "djot",

  rules: last_line(upstream, { line_end: "_newline", file_end: "_eof_or_newline" }),
});
