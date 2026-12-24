// inherits: _last_line
module.exports = grammar(upstream, {
  name: "beancount",

  rules: last_line(upstream, { line_end: "_eol", file_end: "_eof" }),
});
