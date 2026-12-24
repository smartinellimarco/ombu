// https://www.lua.org/manual/5.4/manual.html#6.4.1
// A `]` is one more character when it is the first, and so is a `[` anywhere
const items = $ => {
  const item = choice(
    alias($._raw_character, $.character),
    alias(token.immediate("-"), $.character),
    alias(token.immediate(/[(\[]/), $.character),
    $.range,
    $.class,
  );

  return choice(repeat1(item), seq(alias(token.immediate("]"), $.character), repeat(item)));
};

module.exports = grammar(upstream, {
  name: "luap",

  // A space is what it matches, and so is the break of a line
  extras: _ => [],

  conflicts: ($, original) => [...original, [$._raw_character, $.pattern], [$.character, $.anchor_end]],

  rules: {
    // The last break is the one of a file
    pattern: ($, original) => seq(original, optional($._break)),
    _raw_character: $ => choice(token.immediate(/[^%(\[.\n]/), token.immediate("."), $._break),
    class: ($, original) => choice(original, seq(token.immediate("%"), token.immediate(/[zZ]/))),
    set: $ => prec.left(seq(token.immediate("["), items($), token.immediate("]"), optional($.quantifier))),
    negated_set: $ =>
      prec.left(
        seq(token.immediate("["), token.immediate("^"), items($), token.immediate("]"), optional($.quantifier)),
      ),
    _break: _ => token.immediate("\n"),
  },
});
