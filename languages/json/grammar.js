module.exports = grammar(upstream, {
  name: "json",

  rules: {
    // What a template puts where a value goes, a NaN, a key with no quotes
    _value: ($, original) => choice(original, $.name),
    pair: $ => seq(field("key", choice($.name, $.string)), ":", field("value", $._value)),
    name: _ => token(prec(-1, /[\p{L}_$][\p{L}\p{N}_$]*/)),
  },
});
