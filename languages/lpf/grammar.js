// A string that starts as a comment does is a string: `"#a"`
module.exports = grammar(upstream, {
  name: "lpf",

  rules: { string: _ => seq('"', token.immediate(prec(1, /[^"]+/)), token.immediate('"')) },
});
