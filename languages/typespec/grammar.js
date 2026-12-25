// A string that starts as a comment does is a string: `"//a"`
module.exports = grammar(upstream, {
  name: "typespec",

  rules: {
    quoted_string_fragment: _ => token.immediate(prec(1, /[^"\\\r\n]+/)),
    triple_quoted_string_fragment: _ => token.immediate(prec(1, /[^"\\]+|"{1,2}/)),
  },
});
