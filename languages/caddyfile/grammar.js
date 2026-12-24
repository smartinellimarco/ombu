// https://caddyserver.com/docs/caddyfile/concepts
//
// Rows of words. A row can end with a block of more rows, and what a word is for is up to its place in the row.

const sep1 = (rule, separator) => seq(rule, repeat(seq(separator, rule)));

module.exports = grammar({
  name: "caddyfile",

  externals: $ => [$.heredoc_start, $.heredoc_body, $.heredoc_end],

  extras: $ => [/[ \t\r]/, /\\\r?\n/, $.comment],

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

    block: $ => $._braces,

    _braces: $ => seq("{", repeat($._newline), optional(seq(sep1($._row, repeat1($._newline)), repeat($._newline))), "}"),

    _row: $ => choice($.directive, $.matcher_definition, $.negation),

    // name a b { … }
    directive: $ =>
      prec.right(seq(field("name", $.directive_name), repeat($._argument), optional(field("body", $.block)))),

    directive_name: $ => choice($._word, "import", $.string, $.raw_string),

    // @name path /a
    matcher_definition: $ =>
      seq(
        field("name", $.matcher),
        choice(field("body", $.block), $.directive, $.negation, prec(1, alias($.raw_string, $.expression))),
      ),

    // not path /a
    negation: $ => seq("not", choice(field("body", $.block), $.directive)),

    _argument: $ =>
      choice(
        alias($._word, $.argument),
        alias("import", $.argument),
        alias("not", $.argument),
        $.matcher,
        $.any,
        $.string,
        $.raw_string,
        $.heredoc,
      ),

    matcher: _ => /@[^\s{}"`]+/,

    any: _ => "*",

    _word: $ =>
      seq(
        choice(/[^\s{}"`#@][^\s{}\\]*/, $._replaced, alias($._first_escape, $.escape_sequence)),
        repeat(
          choice(
            token.immediate(/[^\s{}\\]+|[{}]|\\/),
            alias($._replaced_inside, $.placeholder),
            $._variable_inside,
            alias($._escape, $.escape_sequence),
          ),
        ),
      ),

    _first_escape: _ => /\\[{}"]/,

    _escape: _ => token.immediate(prec(1, /\\[{}"]/)),

    _replaced: $ => choice($.placeholder, $.environment_variable),

    // {http.request.uri}, {args[0]}
    placeholder: _ => /\{[a-zA-Z_][^\s{}"]*\}/,

    _replaced_inside: _ => token.immediate(prec(1, /\{[a-zA-Z_][^\s{}"]*\}/)),

    // {$NAME:default}
    environment_variable: $ => seq("{$", $._variable),

    _variable_inside: $ => alias($._immediate_variable, $.environment_variable),

    _immediate_variable: $ => seq(alias(token.immediate(prec(1, "{$")), "{$"), $._variable),

    _variable: $ =>
      seq(
        alias(token.immediate(/[^\s{}:]+/), $.variable_name),
        optional(seq(token.immediate(":"), field("default", optional(alias(token.immediate(/[^{}\n]+/), $.argument))))),
        token.immediate("}"),
      ),

    string: $ =>
      seq(
        '"',
        repeat(
          choice(
            token.immediate(/[^"\\{]+|[\\{]/),
            alias($._replaced_inside, $.placeholder),
            $._variable_inside,
            alias($._escape, $.escape_sequence),
          ),
        ),
        token.immediate('"'),
      ),

    raw_string: $ =>
      seq(
        "`",
        repeat(choice(token.immediate(/[^`{]+|\{/), alias($._replaced_inside, $.placeholder), $._variable_inside)),
        token.immediate("`"),
      ),

    heredoc: $ => seq($.heredoc_start, optional($.heredoc_body), $.heredoc_end),

    comment: _ => /#[^\n]*/,

    _newline: _ => "\n",
  },
});
