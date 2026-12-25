// A string that starts as a comment does is a string: `"//a"`
module.exports = grammar(upstream, {
  name: "rasi",

  rules: {
    string_value: _ => seq('"', optional(token.immediate(prec(1, /([^"\\\n]|\\(.|\n))+/))), token.immediate('"')),
  },
});
