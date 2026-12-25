// A string that starts as a comment does is a string: `'//a'`
module.exports = grammar(upstream, {
  name: "bicep",

  rules: { string_content: _ => token.immediate(prec(1, /[^'$\\]+/)) },
});
