// A comment inside of a hidden rule isn't said to be extra, and nothing tells it from the code around it.
module.exports = grammar(upstream, {
  name: "nix",

  extras: $ => [/\s/, $.line_comment, $.block_comment, $.doc_comment],
  supertypes: ($, original) => original.filter(it => it.name !== "comment"),
  rules: {},
});
