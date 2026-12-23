module.exports = grammar(upstream, {
  name: "sml",

  rules: {
    _atexp: ($, original) => choice(original, $.foreign_exp, $.quotation_exp),

    _dec_no_local: ($, original) => choice(original, $.overload_dec, $.region_dec),

    // The declarations of a `let` or of a `local` are a node, to indent them as one.
    let_exp: $ =>
      seq(
        "let",
        optional($.decs),
        "in",
        field("body", seq($._exp, repeat(seq(";", $._exp)), optional(";"))),
        "end",
      ),

    decs: $ => repeat1(choice(";", $._dec)),

    // http://mlton.org/ForeignFunctionInterface
    // `_import "sin" public: real -> real;`
    foreign_exp: $ =>
      choice(
        seq(
          choice(
            "_address",
            "_build_const",
            "_command_line_const",
            "_const",
            "_export",
            "_import",
            "_prim",
            "_symbol",
          ),
          field("name", choice($.string_scon, "*")),
          repeat(field("attribute", $.attribute)),
          ":",
          field("ty", $._ty),
          optional(seq("=", field("default", choice($.scon_exp, $.vid_exp)))),
          ";",
        ),
        // MLKit: `_export ("incr", incr)`
        seq("_export", $.tuple_exp),
      ),

    attribute: _ =>
      choice(
        "alloc",
        "cdecl",
        "external",
        "impure",
        "inline",
        "private",
        "public",
        "pure",
        "reentrant",
        "runtime",
        "stdcall",
      ),

    // MLton's basis: `_overload 2 + : 'a * 'a -> 'a as Int.+ and Real.+`
    overload_dec: $ =>
      seq(
        "_overload",
        optional(alias(/[0-9]/, $.integer_scon)),
        field("name", $.vid),
        ":",
        field("ty", $._ty),
        "as",
        $.longvid,
        repeat(seq("and", $.longvid)),
      ),

    // MLKit: `let with r in f `r () end`
    region_dec: $ => prec.right(seq("with", repeat1($.vid))),

    // HOL: “x:num”, `x`, ``x``
    quotation_exp: _ =>
      token(choice(/“[^”]*”/, /‘[^’]*’/, /`[^`]+`/, /``([^`]|`[^`])*``/)),

    // MLKit's basis has names as `_IntInf`.
    _alphaAlphaNumeric_ident: _ => /_?[A-Za-z][A-Za-z0-9_']*/,
  },
});
