// https://docs.ton.org/languages/func/overview
const NAME = /`[^`\n]*`|[A-Za-z$][\w$'?:!]*|_[\w$'?:!]+/;

// One `{- -}` can be in another
let block = /\{-([^-]|-+[^-}])*-+\}/;
for (let depth = 0; depth < 4; depth++) {
  block = seq("{-", repeat(choice(/[^-{]/, /-+[^-{}]/, /-*\{+[^-{]/, seq(/[-{]*/, block))), /-+\}/);
}

const separated = rule => optional(seq(rule, repeat(seq(",", rule))));

module.exports = grammar(upstream, {
  name: "func",

  rules: {
    identifier: _ => NAME,

    function_name: _ => token(seq(optional(/[.~]/), NAME)),

    // #pragma version ^0.4.4;
    pragma_directive: $ =>
      seq(
        "#pragma",
        choice(
          "allow-post-modification",
          "compute-asm-ltr",
          seq(choice("not-version", "test-version-set", "version"), choice($.version, seq('"', $.version, '"'))),
        ),
        ";",
      ),

    version: _ => /(\^|<=|>=|<|>|=)?\d+(\.\d+)*/,

    try_statement: $ =>
      seq(
        "try",
        field("body", $.block_statement),
        "catch",
        optional(seq("(", separated(choice($.identifier, $.underscore)), ")")),
        field("handler", $.block_statement),
      ),

    // In quotes the spaces are of the text
    multiline_asm_instruction: $ =>
      seq(
        '"""',
        repeat(alias(token.immediate(/[^"]+|"/), $.multiline_string_fragment)),
        token.immediate(prec(1, '"""')),
      ),

    comment: _ => token(choice(/;;[^\n]*/, block)),
  },
});
