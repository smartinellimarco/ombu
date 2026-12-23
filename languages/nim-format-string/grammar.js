// The strings of `fmt` and `&` of Nim: https://nim-lang.org/docs/strformat.html
module.exports = grammar({
  name: "nim_format_string",

  extras: _ => [],

  rules: {
    format_string: $ => repeat(choice($._text, $.escaped_brace, $.interpolation)),

    _text: _ => /[^{}]+/,

    escaped_brace: _ => choice("{{", "}}"),

    interpolation: $ =>
      seq(
        "{",
        field("value", $.expression),
        optional(alias(/=\s*/, "=")),
        optional(field("format", $.format_specifier)),
        "}",
      ),

    // What closes it closes it everywhere, but a `:` and a `=` in parentheses are of the expression.
    expression: $ => repeat1($._piece),

    _piece: $ => choice(/[^{}()"'\\:=<>!~+\-*\/&|$@?^%.]+/, "\\", $.escape_sequence, $._operator, $._quoted, $._group),

    _operator: _ => /[<>!~+\-*\/&|$@?^%.]+=?|==|=~/,

    _quoted: $ =>
      choice(
        seq('"', repeat(choice(/[^"\\{}]+/, /\\[^{}:]/, $.escape_sequence)), '"'),
        seq("'", choice(/[^'\\{}]/, /\\[^{}:]\w*/, $.escape_sequence), "'"),
      ),

    escape_sequence: _ => /\\[{}:]/,

    _group: $ => seq("(", repeat(choice($._piece, ":", "=")), ")"),

    // `:>10.2f`, or what the `formatValue` of a type of its own reads, as `:yyyy-MM-dd`
    format_specifier: $ =>
      seq(
        ":",
        choice(
          $.custom,
          seq(
            optional($.align),
            optional($.sign),
            optional("#"),
            optional("0"),
            optional($.width),
            optional($.precision),
            optional($.type),
          ),
        ),
      ),

    align: _ => /[^{}]?[<^>]/,

    sign: _ => /[-+ ]/,

    width: _ => /[1-9][0-9]*/,

    precision: _ => /\.[0-9]+/,

    type: _ => /[A-Za-z]/,

    custom: _ => /[^{}]*[A-Za-z][^{}<^>][^{}]*/,
  },
});
