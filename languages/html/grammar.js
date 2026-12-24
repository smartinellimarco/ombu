// https://html.spec.whatwg.org/multipage/parsing.html#tokenization

module.exports = grammar(upstream, {
  name: "html",

  externals: ($, original) => original.concat([$._less_than]),

  rules: {
    _node: ($, original) => choice(original, $.cdata, $.processing_instruction, alias($._loose, $.text)),

    // What isn't a tag or an entity is text
    _loose: $ => choice("&", ">", $._less_than),

    cdata: _ => /<!\[CDATA\[([^\]]|\][^\]]|\]\]+[^\]>])*\]\]+>/,

    processing_instruction: _ => /<\?[^>]*>/,

    // The name can be of the other language too: `</{{ a }}>`
    erroneous_end_tag: $ => seq("</", optional($.erroneous_end_tag_name), ">"),

    // In a template the value can be of the other language: `a={{ b }} c`
    attribute: $ =>
      seq($.attribute_name, optional(seq("=", optional(choice($.attribute_value, $.quoted_attribute_value))))),

    attribute_name: _ => /[^<>"'\/=\s]+/,

    attribute_value: _ => token.immediate(/[^<>"'=\s][^<>"'\s]*/),
  },
});
