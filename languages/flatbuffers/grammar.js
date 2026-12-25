// A string that starts as a comment does is a string: `"//a"`
module.exports = grammar(upstream, {
  name: "flatbuffers",

  rules: {
    string_constant: $ =>
      seq('"', repeat(choice(token.immediate(prec(2, /[^"\\]+/)), $.escape_sequence)), token.immediate('"')),
  },
});
