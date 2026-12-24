[
  (arguments)
  (block)
  (metadata)
  (metadata_section)
  (parameters)
  (section_body)
  (source_block)
  (source_section)
  (tuple)
  (vector)
] @indent

(instruction) @indent

[
  ")"
  "}"
] @outdent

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
