; From Helix (MPL-2.0).

(grammar_rule
  "{" @anchor) @indent

(term
  "(") @indent

[
  ")"
  "}"
] @outdent

(block_comment) @opaque
