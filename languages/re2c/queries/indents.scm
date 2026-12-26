; What is around of a block is of the file, so its lines count from where it opens
(block
  (block_start) @anchor) @align @indent.always

[
  (action)
  (definition)
] @indent

[
  (block_end)
  "}"
] @outdent

(list
  "]" @outdent)

; What is left open
(ERROR
  (block_start) @opener @anchor) @align @indent.always @extend

(ERROR
  (name) @_before
  .
  "=" @opener) @indent @extend

(ERROR
  "=" @indent @extend)

(comment) @opaque
