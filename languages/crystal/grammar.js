// What leaves is an expression, as in `a || return`
module.exports = grammar(upstream, {
  name: "crystal",

  rules: {
    or: ($, original) =>
      choice(original, prec.left("logical_or_operator", seq($._expression, alias("||", $.operator), $._leaving))),

    and: ($, original) =>
      choice(original, prec.left("logical_and_operator", seq($._expression, alias("&&", $.operator), $._leaving))),

    _leaving: $ => choice($.return, $.next, $.break),
  },
});
