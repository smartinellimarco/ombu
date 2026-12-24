module.exports = grammar(upstream, {
  name: "javadoc",

  externals: ($, original) => original.concat([$.margin, $._no_margin]),

  // The star a line starts with, that isn't of its text
  extras: $ => [/\s/, $.margin],

  rules: {
    // The lines of `///` can come as one text, with nothing between them, so a text ends before a `///`.
    document: $ =>
      choice(
        seq($._multiline_begin, optional($.description), repeat($.block_tag), optional($._multiline_end)),
        repeat1(
          seq(
            $._singleline_begin,
            optional(
              choice(alias($.description, $.markdown_description), $.markdown_fenced_code_block, $.block_tag),
            ),
          ),
        ),
      ),

    description: $ => repeat1(choice($._text, $._slashes, $._inline_tag_actual, $._inline_tag_false_positive)),

    _text: _ =>
      token(
        prec(
          -1,
          /([^*{}@\s\/]|\/{1,2}[^*{}\s\/])([^*{}\n\/]|\/{1,2}[^*{}\n\/]|\*+[^*{}\n\/])*(\n[ \t]*\/\/\/[ \t]*([^*{}@\s\/`]|\/{1,2}[^*{}\s\/])([^*{}\n\/]|\/{1,2}[^*{}\n\/]|\*+[^*{}\n\/])*)*/,
        ),
      ),

    _slashes: _ => token(prec(-1, /\/{1,2}/)),

    markdown_fenced_code_block: _ => token(/````*[^`]+````*/),

    snippet_tag: $ =>
      seq(
        field("name", alias("@snippet", $.tag_name)),
        optional(field("attributes", $.attributes)),
        optional(seq(":", field("body", $.snippet))),
      ),

    // The code of a snippet by lines, with no `*` before them, so it can be read as what it is.
    snippet: $ => seq(choice(token.immediate(/[ \t]*\n/), $._no_margin), repeat($._snippet_piece)),

    _snippet_piece: $ =>
      choice(
        $._margin,
        $._no_margin,
        $.snippet_line,
        seq(alias($._open, $.snippet_line), repeat($._snippet_piece), alias("}", $.snippet_line)),
      ),

    _margin: _ => token(prec(3, /[ \t]*(\*|\/\/\/)[ \t]?/)),

    _open: _ => token(prec(2, /[^{}\n]*\{\n?/)),

    snippet_line: _ => token(prec(2, /[^{}\n]+\n?|\n/)),
  },
});
