// The names `qmv` and `qcp` give to an editor: https://www.nongnu.org/renameutils/
//
// A line has the name of a file, and the one it will have.
module.exports = grammar({
  name: "qmv",

  extras: _ => [],

  rules: {
    source_file: $ => seq(optional($._line), repeat(seq(/\r?\n/, optional($._line)))),

    _line: $ =>
      seq(
        optional($._blank),
        choice(
          seq(field("source", $.path), $._blank, field("destination", $.path), optional($._blank)),
          seq(field("destination", $.path), optional($._blank)),
        ),
      ),

    _blank: _ => /[ \t]+/,

    path: $ => choice(seq(repeat1($.directory), optional($.name)), $.name),

    directory: $ => prec.right(seq(optional($._text), "/")),

    name: $ => $._text,

    _text: $ => repeat1(choice(/[^\s\/\\]+/, $.escape_sequence)),

    escape_sequence: _ => /\\([0-7]{1,3}|[^\r\n])/,
  },
});
