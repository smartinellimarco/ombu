; From Helix (MPL-2.0).

(grammar_rule
  "{" @anchor) @indent

[
  (group)
  (push)
] @indent

[
  ")"
  "}"
] @outdent

(block_comment) @opaque
