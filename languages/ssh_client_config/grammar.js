const HEADS = ["host", "match"];

module.exports = grammar(upstream, {
  name: "ssh_client_config",

  rules: {
    client_config: $ => seq(repeat($._option), repeat($.block)),

    // `Host` and `Match` hold what is below them until the next one
    block: $ => prec.right(seq(field("head", choice($.host, $.match)), repeat($._option))),

    _option: ($, original) => choice(...original.members.filter(it => !HEADS.includes(it.name))),
  },
});
