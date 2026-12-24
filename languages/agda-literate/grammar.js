// https://agda.readthedocs.io/en/latest/tools/literate-programming.html
module.exports = grammar({
  name: "agda_literate",

  extras: _ => [],

  rules: {
    source_file: $ => repeat(choice($.text, $.code_block)),

    text: $ => prec.right(repeat1($._line)),

    code_block: $ => prec.right(seq($.code_begin, optional($.code), optional($.code_end))),

    code_begin: _ => token(prec(1, /[ \t]*\\begin\{code\}[^\n]*\n/)),

    code: $ => prec.right(repeat1($._line)),

    // What goes after it in its line is text: `\end{code}}`
    code_end: _ => token(prec(1, /[ \t]*\\end\{code\}/)),

    _line: _ => /[^\n]*\n|[^\n]+/,
  },
});
