; What is around of a block is of the file, so its lines count from where it opens
(block
  (block_start) @anchor) @align @indent.always

[
  (action)
  (definition)
  (list)
] @indent

[
  (block_end)
  "}"
] @outdent

(list
  "]" @outdent)

(comment) @opaque
