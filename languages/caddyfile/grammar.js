// inherits: _caddyfile

module.exports = grammar({
  name: "caddyfile",

  externals: caddyfile_externals,
  extras: caddyfile_extras,

  rules: {
    source_file: $ =>
      seq(
        repeat($._newline),
        optional(seq($.global_options, repeat($._newline))),
        repeat(
          choice(
            seq($.import, repeat1($._newline)),
            seq(choice($.snippet_definition, $.named_route), repeat($._newline)),
          ),
        ),
        optional(choice($.import, $._sites, $.single_site)),
      ),

    global_options: $ => $._braces,

    // (name) { … }
    snippet_definition: $ => seq(field("name", $.snippet_name), field("body", $.block)),

    snippet_name: _ => /\([^\s(){}]+\)/,

    // &(name) { … }
    named_route: $ => seq(field("name", $.route_name), field("body", $.block)),

    route_name: _ => /&\([^\s(){}]+\)/,

    import: $ => prec.right(seq(field("name", alias("import", $.directive_name)), repeat($._argument))),

    _sites: $ =>
      seq(
        $.site_block,
        repeat(
          choice($._newline, $.site_block, $.snippet_definition, $.named_route, seq($.import, $._newline)),
        ),
        optional($.import),
      ),

    // a.com, b.com { … }
    site_block: $ => seq($._addresses, field("body", $.block)),

    // With only one site its braces can be left out
    single_site: $ => prec.right(seq($._addresses, repeat(seq($._newline, optional($._row))))),

    _addresses: $ => sep1(field("name", $.site_address), seq(",", repeat($._newline))),

    site_address: $ => choice($._address, $.string),

    _address: $ =>
      seq(
        choice(/[^\s{}",(&#][^\s{},]*/, $._replaced),
        repeat(choice(token.immediate(/[^\s{},]+/), alias($._replaced_inside, $.placeholder), $._variable_inside)),
      ),

    ...caddyfile_rows,
  },
});
