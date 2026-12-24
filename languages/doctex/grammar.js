// The source of a package of LaTeX: what starts with a `%` documents, and the rest is its code.
// https://ctan.org/pkg/docstrip
module.exports = grammar({
  name: "doctex",

  extras: _ => [],

  rules: {
    source_file: $ =>
      seq(
        repeat(choice($.comment, $.guard, $.guarded, $.code, seq("%", $.documentation))),
        optional(seq("%", optional(alias($._pieces, $.documentation)))),
      ),

    comment: _ => /%%[^\n]*\n?/,

    // %<*package>, %</package>
    guard: _ => token(prec(1, /%<[*\/@][^>\n]*>/)),

    // %<package&!debug>\def\a{b}: the lines of an option, which can be instead of others, are a text of their own
    guarded: $ => prec.right(repeat1($._guarded_line)),
    _guarded_line: $ => prec.right(1, seq(alias($._line_guard, $.guard), optional(alias($._line, $.code)))),
    _line_guard: _ => token(prec(1, /%<[^*\/@>\n][^>\n]*>/)),

    // Only the last line can have no end: with it no other can be cut and go on as code
    documentation: $ => seq(optional($._pieces), "\n"),
    _pieces: $ => repeat1(choice($._text, $.verbatim, $.remark)),

    _text: _ => token.immediate(prec(1, /([^|^\\\n]|\\[^\n])+|[|^\\]/)),

    // |\relax|
    verbatim: _ => token.immediate(prec(2, /\|[^|\n]+\|/)),

    // ^^A is the `%` of what documents
    remark: _ => token.immediate(prec(2, /\^\^A[^\n]*/)),

    code: $ => prec.right(repeat1($._line)),
    _line: _ => token(prec(-1, /[^%\n][^\n]*\n?|\n/)),
  },
});
