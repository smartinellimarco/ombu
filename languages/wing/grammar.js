// https://www.winglang.io/docs/language-reference

module.exports = grammar(upstream, {
  name: "wing",

  rules: {
    // @type(Array<num>) has a type, and the other intrinsics have values.
    intrinsic: ($, original) =>
      choice(
        original,
        seq(field("name", alias("@type", $.intrinsic_identifier)), "(", field("type", $._type), ")"),
      ),
  },
});
