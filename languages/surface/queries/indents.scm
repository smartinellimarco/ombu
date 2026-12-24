; `<br>` ends where it starts
((tag
  (start_tag
    (tag_name) @_tag)) @indent
  (#not-any-of? @_tag
    "area" "base" "br" "col" "command" "embed" "hr" "img" "input" "keygen" "link" "meta" "param" "source" "track"
    "wbr"))

[
  (block)
  (component)
  (expression)
  (macro_component)
  (self_closing_component)
  (self_closing_slot)
  (self_closing_tag)
  (slot)
  (start_component)
  (start_slot)
  (start_tag)
] @indent

[
  "/>"
  "}"
  (end_block)
  (end_component)
  (end_slot)
  (end_tag)
] @outdent

[
  (start_component
    ">" @outdent)
  (start_slot
    ">" @outdent)
  (start_tag
    ">" @outdent)
]

; {#else} goes with its {#if}, and {#match} inside of its {#case}
((start_subblock
  (block_name) @_name) @outdent
  (#not-eq? @_name "match"))

((subblock
  (start_subblock
    (block_name) @_name)) @indent
  (#eq? @_name "match"))

[
  (comment)
  (raw_text)
] @opaque

; The blanks of these are of their text
((tag
  (start_tag
    (tag_name) @_tag)) @opaque
  (#any-of? @_tag "pre" "textarea"))
