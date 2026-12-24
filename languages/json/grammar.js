const list = rule => optional(seq(rule, repeat(seq(",", rule)), optional(",")));

module.exports = grammar(upstream, {
  name: "json",

  word: $ => $.name,

  rules: {
    // The comma of the end is of JSONC, and in a template what goes after it can be of the other language
    object: $ => seq("{", list($.pair), "}"),
    array: $ => seq("[", list($._value), "]"),

    // What a template puts where a value goes, a NaN, a key with no quotes
    _value: ($, original) => choice(original, $.name),
    pair: $ => seq(field("key", choice($.name, $.string)), ":", field("value", $._value)),
    name: _ => token(prec(-1, /[\p{L}_$][\p{L}\p{N}_$]*/)),
  },
});
