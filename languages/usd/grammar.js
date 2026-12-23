// https://openusd.org/release/spec_usdaencoding.html
const separated = rule => seq(rule, repeat(seq(",", rule)), optional(","));
const quoted = ($, quote, content) =>
  seq(
    quote,
    repeat(choice(alias(content, $.string_content), alias($._escape_sequence1, $.escape_sequence))),
    quote,
  );
const quotedLines = ($, quote, content) =>
  prec.right(
    seq(
      quote.repeat(3),
      repeat(
        choice(
          alias(content, $.string_content),
          alias($._escape_sequence1, $.escape_sequence),
          alias(quote, $.string_content),
        ),
      ),
      quote.repeat(3),
    ),
  );

module.exports = grammar(upstream, {
  name: "usd",

  rules: {
    _identifier: _ => /[\p{XID_Continue}_]+/,

    _double_quote_literal: $ => quoted($, '"', $._double_string_content),
    _single_quote_literal: $ => quoted($, "'", $._single_string_content),
    _double_multi_literal: $ => quotedLines($, '"', $._double_string_content),
    _single_multi_literal: $ => quotedLines($, "'", $._single_string_content),

    attribute_type: $ => seq($._identifier, repeat(seq("::", $._identifier)), optional("[]")),

    float: ($, original) => choice(original, "nan"),

    animation_block: _ => "AnimationBlock",

    _attribute_value: ($, original) => choice(original, $.animation_block),

    // symmetryFunction = mirror
    _metadata_value: ($, original) => choice(original, $.string_dictionary, $.identifier),

    string_dictionary: $ => seq("{", separated(seq($.string, ":", $.string)), "}"),
  },
});
