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
  (directive)
  (expression)
  (script_element)
  (self_closing_component)
  (self_closing_slot)
  (self_closing_tag)
  (slot)
  (start_block)
  (start_component)
  (start_slot)
  (start_subblock)
  (start_tag)
  (style_element)
] @indent

[
  "%>"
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

; <% else %> goes with its <%= if %>, and <% :a -> %> inside of its <%= case %>
((start_subblock
  (expression_value) @_clause) @outdent
  (#not-match? @_clause "->\\s*$"))

((subblock
  (start_subblock
    (expression_value) @_clause)) @indent
  (#match? @_clause "->\\s*$"))

(comment) @opaque

; What is left open
((block
  (_) @_last
  .) @extend
  (#not-kind-eq? @_last "end_block"))

((block
  (subblock
    (start_subblock
      (expression_value) @_clause)) @extend
  .)
  (#match? @_clause "->\\s*$"))

(ERROR
  [
    "<"
    (start_component)
    (start_slot)
    (start_tag)
  ] @opener) @indent @extend

; The blanks of these are of their text
((tag
  (start_tag
    (tag_name) @_tag)) @opaque
  (#any-of? @_tag "pre" "textarea"))
