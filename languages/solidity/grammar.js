module.exports = grammar(upstream, {
  name: "solidity",

  rules: {
    // `a ? b : c ? d : e` is `a ? b : (c ? d : e)`
    ternary_expression: ($) => prec.right(seq($.expression, "?", $.expression, ":", $.expression)),
  },
});
