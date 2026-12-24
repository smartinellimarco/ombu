module.exports = grammar(upstream, {
  name: "udev",

  rules: {
    // The last line can end with the file
    rules: $ => seq(repeat(seq(optional($._line), /\n/)), optional($._line)),

    _line: $ => choice($.rule, $.comment),

    // A comma can be missing, or be the last thing
    rule: $ => repeat1(seq(choice($.assignment, $.match), optional(","))),
  },
});
