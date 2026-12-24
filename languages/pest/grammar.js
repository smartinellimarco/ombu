// https://pest.rs/book/grammars/syntax.html
// https://github.com/pest-parser/pest/blob/master/meta/src/grammar.pest

module.exports = grammar({
  name: "pest",

  externals: $ => [
    $.block_comment,
    // It is never there: where it can go there are no comments
    $._in_a_string,
  ],

  extras: $ => [/\s/, $.line_comment, $.block_comment],

  word: $ => $.identifier,

  rules: {
    pest: $ => repeat($.grammar_rule),

    grammar_rule: $ =>
      seq(field("name", $.identifier), "=", optional($.modifier), "{", field("body", $.expression), "}"),

    modifier: _ => choice("!", "$", "@", "_"),

    expression: $ => seq(optional("|"), $.term, repeat(seq(choice("|", "~"), $.term))),

    // #tag = !a+
    term: $ => seq(optional(seq($.node_tag, "=")), repeat(choice("!", "&")), $._node, repeat($.postfix_operator)),

    node_tag: _ => /#[a-zA-Z_][a-zA-Z0-9_]*/,

    _node: $ =>
      choice(
        $.group,
        $.identifier,
        alias("PEEK", $.identifier),
        $.insensitive_string,
        $.peek_slice,
        $.push,
        $.range,
        $.string,
      ),

    group: $ => seq("(", $.expression, ")"),

    push: $ => choice(seq("PUSH", "(", $.expression, ")"), seq("PUSH_LITERAL", "(", $.string, ")")),

    // PEEK[0..-1]
    peek_slice: $ => seq("PEEK", "[", optional($.integer), "..", optional($.integer), "]"),

    insensitive_string: $ => seq("^", $.string),

    range: $ => seq($.character, "..", $.character),

    // ?, *, +, {2}, {2,3}, {,3}
    postfix_operator: $ =>
      choice(
        "*",
        "+",
        "?",
        seq("{", choice($.integer, seq(optional($.integer), ",", optional($.integer))), "}"),
      ),

    string: $ =>
      seq('"', repeat(choice(token.immediate(prec(1, /[^"\\]+/)), $.escape_sequence, $._in_a_string)), token.immediate('"')),

    character: $ => seq("'", choice(token.immediate(/[^'\\]/), $.escape_sequence), token.immediate("'")),

    escape_sequence: _ => token.immediate(/\\(x[0-9a-fA-F]{2}|u\{[0-9a-fA-F]{2,6}\}|[^xu])/),

    integer: _ => /-?[0-9]+/,

    identifier: _ => /[a-zA-Z_][a-zA-Z0-9_]*/,

    line_comment: _ => /\/\/[^\n]*/,
  },
});
