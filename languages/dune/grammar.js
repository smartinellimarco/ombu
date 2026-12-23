// The files of Dune, written from https://dune.readthedocs.io/en/stable/reference/lexical-conventions.html

module.exports = grammar({
  name: "dune",

  extras: $ => [/\s/, $.comment, $.block_comment],

  rules: {
    // A file that starts with `(* -*- tuareg -*- *)` is written in OCaml
    program: $ => choice(repeat($._item), $.ocaml),

    ocaml: _ => token(prec(1, /\(\*([^\n]|\n)*/)),

    _item: $ => choice($._datum, $.sexp_comment),

    _datum: $ => choice($.list, $.string, $.number, $.symbol),

    list: $ => seq("(", repeat($._item), ")"),

    number: _ => /-?\d+(\.\d+)*/,

    // In one word: lib%{ext_dll}
    symbol: $ =>
      seq(choice(/([^\s()";%]|%[^\s()";{])+|%/, $.variable), repeat(choice($._part, alias($._inner, $.variable)))),

    _part: _ => token.immediate(/([^\s()";%]|%[^\s()";{])+|%/),

    // %{deps}, %{lib:name:file}
    variable: $ => seq("%{", $._reference),

    _inner: $ => seq(alias(token.immediate(prec(2, "%{")), "%{"), $._reference),

    _reference: $ =>
      seq(
        alias(token.immediate(/[^\s:%{}"]+/), $.name),
        optional(seq(token.immediate(":"), repeat(choice(alias(token.immediate(/[^%{}"\n]+/), $.argument), alias($._inner, $.variable))))),
        token.immediate("}"),
      ),

    string: $ =>
      choice(
        seq('"', repeat(choice($._content, alias(token.immediate(/\n/), $.string_content))), token.immediate('"')),
        // A string of many lines, each one after a "\| or a "\>
        prec.right(repeat1($._line)),
      ),

    _line: $ =>
      prec.right(
        seq(
          alias(token(prec(1, /"\\[|>]/)), '"\\|'),
          repeat(choice($._content, alias(token.immediate('"'), $.string_content))),
        ),
      ),

    _content: $ =>
      choice(
        alias(token.immediate(prec(1, /([^"\\%\n]|%[^"\\%{\n])+|%/)), $.string_content),
        $.escape_sequence,
        alias($._inner, $.variable),
      ),

    escape_sequence: _ => token.immediate(prec(1, /\\(\r?\n[ \t]*|x[0-9a-fA-F]{2}|\d{3}|[^\n])/)),

    comment: _ => token(seq(";", /.*/)),

    block_comment: $ => seq("#|", repeat(choice(/[^#|]+/, /#+/, /\|+/)), token(prec(1, "|#"))),

    sexp_comment: $ => seq("#;", $._datum),
  },
});
