module.exports = grammar(upstream, {
  name: "awk",

  rules: {
    // BEGIN { a }; /b/ { c }
    program: $ => repeat(choice($.rule, $.func_def, $.directive, $.comment, ";")),
  },
});
