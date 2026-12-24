// inherits: _last_line
module.exports = grammar(upstream, {
  name: "rpmspec",

  rules: last_line(upstream, { file_end: "_end_of_file" }),
});
