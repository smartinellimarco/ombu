// https://github.com/ucsd-progsys/elsa
// After a `:`, a step says which normal form it ends in: `=b:w>`.
const NORMAL_FORM = /(:[swh])?/;

module.exports = grammar({
  name: "elsa",

  extras: $ => [/\s/, $.comment],

  word: $ => $.identifier,

  rules: {
    source_file: $ => repeat(choice($.definition, $.reduction)),

    definition: $ => seq("let", field("name", $.identifier), "=", field("value", $._term)),

    reduction: $ =>
      seq(
        choice("eval", "conf"),
        field("name", $.identifier),
        ":",
        field("root", $._term),
        repeat($.reduction_step),
      ),

    reduction_step: $ => seq($.step, field("result", $._term)),

    step: _ =>
      choice(
        token(seq("=", choice("a", "b", "d", "e", "n", "p", "*", "n*", "p*", "~"), NORMAL_FORM, ">")),
        token(seq("<", choice("b", "e", "n", "p", "*", "n*", "p*"), "=")),
      ),

    _term: $ => choice($.abstraction, $.application, $._operand),

    _operand: $ => choice($.identifier, $.parenthesized),

    parenthesized: $ => seq("(", $._term, ")"),

    abstraction: $ => seq("\\", $.parameters, "->", field("body", $._term)),

    parameters: $ => repeat1($.identifier),

    application: $ =>
      prec.left(seq(field("function", choice($.application, $._operand)), field("argument", $._operand))),

    identifier: _ => /\p{L}[\p{L}\p{N}_#']*/,

    comment: _ => token(choice(/--[^\n]*/, /\{-([^-]|-+[^-}])*-+\}/)),
  },
});
