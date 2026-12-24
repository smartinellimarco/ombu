// The actions of ocamlyacc and Menhir are OCaml with a few names more:
// https://gallium.inria.fr/~fpottier/menhir/manual.html#sec%3Apositions
const POSITIONS =
  /\$(\d+|(start|end|symbolstart)(pos|ofs)|s?loc|syntaxerror|previouserror|v\d+)/;

module.exports = grammar(upstream, {
  name: "ocaml",

  rules: {
    // `"\("`: a `\` that escapes nothing is only a `\`
    string_content: ($, original) => repeat1(choice(...original.content.members, /\\([^\\"'ntbr \r\n0-9xou]|[0-9]{1,2}|[oux])/)),

    ocamlyacc_value: _ => POSITIONS,

    // `$1 :> a`, alone in an action
    expression_item: ($, original) => choice(original, seq($._sequence_expression, $._type_constrained)),
  },
});
