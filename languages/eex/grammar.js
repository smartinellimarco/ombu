// inherits: _eex

module.exports = grammar({
  name: "eex",

  externals: $ => [...externals_of_eex($), $.text],

  rules: {
    // A clause or an `end` alone is of a block that is in another file, or half written.
    fragment: $ => repeat(choice($._node, $.start_subblock, $.end_block)),

    _node: $ => choice($.text, $.comment, $.directive, $.quoted_directive, $.block),

    comment: _ => token(comment_of_eex),

    ...rules_of_eex,

    // <%% a %>, that is `<% a %>` in what this makes

    quoted_directive: $ => seq(choice("<%%", "<%%="), repeat(choice($.quoted_value, $.directive)), "%>"),

    quoted_value: _ => /([^%<\s]|%[^>]|<[^%])([^%<]|%[^>]|<[^%])*/,
  },
});
