// The first version of the language, that Nomad, Consul and Vault still read, has strings for names and
// blocks in objects: https://github.com/hashicorp/hcl/tree/v1.0.0

module.exports = grammar(upstream, {
  name: "hcl",

  rules: {
    body: $ => repeat1(seq(choice($.attribute, $.block), optional($._comma))),
    attribute: $ => seq($._name, "=", $.expression),
    // driver.allowlist = "docker"
    _name: $ => choice($.identifier, $.string_lit, seq($.identifier, repeat1(seq(".", $.identifier)))),
    block: $ =>
      seq(
        choice($.identifier, $.string_lit),
        repeat(choice($.string_lit, $.identifier)),
        $.block_start,
        optional($.body),
        $.block_end,
      ),
    _object_elems: $ =>
      seq(
        choice($.object_elem, $.block),
        repeat(seq(optional($._comma), choice($.object_elem, $.block))),
        optional($._comma),
      ),
  },
});
