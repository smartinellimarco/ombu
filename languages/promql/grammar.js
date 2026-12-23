module.exports = grammar(upstream, {
  name: "promql",

  rules: {
    _query: $ => choice($._query_expression, seq("(", $._query, ")")),
  },
});
