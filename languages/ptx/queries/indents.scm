[
  (metadata)
  (metadata_section)
  (source_block)
  (source_section)
] @indent

(instruction) @indent

; A label goes at the margin
(label) @margin

[
  (comment)
  (source_text)
] @opaque

; What is left open
(ERROR
  (identifier) @opener
  .
  (space)
  "," @indent @extend)
