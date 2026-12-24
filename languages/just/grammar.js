module.exports = grammar(upstream, {
  name: "just",

  rules: {
    // #!{{ shebang }}
    shebang_line: ($, original) =>
      choice(original, seq(/( |\t)+/, "#!", $.interpolation, repeat($._recipe_line_choice), $._eol)),
  },
});
