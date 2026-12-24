; From Helix (MPL-2.0).

[
  (arguments)
  (block)
  (declaration)
  (keyframe_block_list)
  (parameters)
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

(ERROR
  [
    ":"
    "@media"
  ] @opener) @indent @extend

(comment) @opaque
