; From Helix (MPL-2.0).

[
  (arguments)
  (block)
  (declaration)
  (keyframe_block_list)
  (parenthesized_value)
] @indent

[
  ")"
  "}"
] @outdent

; The queries of a media go one level in, and its block starts from where it does
(media_statement
  (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(media_statement
  (block) @align @indent.always) @anchor

; What is left open
(_
  [
    ","
    ":"
  ] @extend .)

((declaration
  (string_value) @extend .)
  (#not-one-line? @extend))

(ERROR
  [
    ":"
    "@media"
    "@supports"
  ] @opener) @indent @extend

(comment) @opaque
