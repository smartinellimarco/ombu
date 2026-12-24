// https://www.lua.org/manual/5.4/manual.html#6.4.1
module.exports = grammar(upstream, {
  name: "luap",

  // A space is what it matches, and so is the break of a line
  extras: _ => [],

  conflicts: ($, original) => [...original, [$._raw_character, $.pattern], [$.character, $.anchor_end]],

  rules: {
    // The last break is the one of a file
    pattern: ($, original) => seq(original, optional($._break)),
    _raw_character: $ => choice(token.immediate(/[^%(\[.\n]/), token.immediate("."), $._break),
    _break: _ => token.immediate("\n"),
  },
});
