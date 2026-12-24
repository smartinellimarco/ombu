module.exports = grammar(upstream, {
  name: "julia",

  // The types that name one another: https://docs.julialang.org/en/v1.14-dev/manual/types/
  rules: {
    compound_statement: ($, original) =>
      choice(original, seq("typegroup", $._block_start, optional($._body), alias($._end, "end"))),
  },
});
