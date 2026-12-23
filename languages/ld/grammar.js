// The scripts of a kernel, `*.lds.S`, go through the preprocessor of C: a line of it can be anywhere, and
// a macro is a statement or a section.
module.exports = grammar(upstream, {
  name: "ld",

  extras: ($, original) => original.concat([$.preprocessor]),

  conflicts: ($, original) =>
    original.concat([
      [$.input_section_spec_no_keep, $.macro_call],
      [$.macro_call],
      [$.macro_call, $.section],
      [$.macro_call, $.wildcard_name],
    ]),

  rules: {
    preprocessor: _ => token(seq("#", /[ \t]*[a-z]+/, /([^\\\n]|\\\r?\n|\\[^\r\n])*\n?/)),

    sec_or_group_p1: $ => repeat1(choice($.section, $.statement_anywhere, $.macro_call)),

    statement: ($, original) => choice(original, $.macro_call),

    macro_call: $ =>
      prec.dynamic(
        -1,
        seq(
          field("name", $.NAME),
          optional(seq("(", optional(seq($.exp, repeat(seq(",", $.exp)))), ")")),
          optional(";"),
        ),
      ),
  },
});
