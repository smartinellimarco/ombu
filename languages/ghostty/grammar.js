// inherits: _last_line
module.exports = grammar(upstream, {
  name: "ghostty",

  externals: $ => [$._file_end],

  rules: {
    ...last_line(upstream),

    // Without its end, that the last one can lack
    comment: _ => /#[^\r\n]*/,

    // One of a single character too
    string: ($, original) => ({
      ...original,
      content: choice(...original.content.members.slice(0, -1), seq(/[^#\s\?]/, optional($._raw_value))),
    }),

    // `keybind = a=ignore`, with a blank before the key. The name of a table is written as one: `foo/a=ignore`
    key: ($, original) =>
      seq(original.members[0], field("bind", choice($._key_table_identifier, token.immediate(/["'\/+]/)))),
  },
});
