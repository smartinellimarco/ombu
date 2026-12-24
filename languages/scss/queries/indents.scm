; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (block)
  (declaration)
  (list_value)
  (map_value)
  (mixin_block)
  (parameters)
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
  ] @indent @extend)

(ERROR
  "," @extend)

(comment) @opaque
