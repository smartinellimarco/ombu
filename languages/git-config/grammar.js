const line_end = /\r?\n/;

module.exports = grammar(upstream, {
  name: "git_config",

  rules: {
    // The last line can end with the file
    config: $ => seq(repeat(choice($.section, seq(optional($.comment), line_end))), optional($.comment)),

    section: $ => prec.right(seq($.section_header, repeat(seq(optional($._entry), line_end)), optional($._entry))),

    // `a = b # c`, and what is after a `[section]` in its line
    _entry: $ => prec.right(choice(seq($.variable, optional($.comment)), $.comment)),
  },
});
