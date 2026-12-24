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

    // The escapes of a string
    non_interpolated_string: $ =>
      seq(
        '#"',
        repeat(choice($._non_interpolated_string_fragment, alias($._escape_sequence, $.escape_sequence))),
        '"',
      ),
    string: $ =>
      seq(
        '"',
        repeat(
          choice($._string_fragment, alias($._escape_sequence, $.escape_sequence), $.template_substitution),
        ),
        '"',
      ),
  },
});
