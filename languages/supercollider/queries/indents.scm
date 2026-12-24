[
  (arguments)
  (array)
  (class_body)
  (event)
  (function)
  (generator)
  (index_expression)
  (range)
] @indent

[
  "]"
  "}"
] @outdent

([
  (arguments
    ")" @outdent)
  (event
    ")" @outdent)
  (range
    ")" @outdent)
])

; The block of a file, `(` alone in its line, has its code at its level
((parenthesized_expression
  ")" @outdent) @indent
  (#not-has-parent? @indent "source_file"))

((parenthesized_expression
  ")" @outdent) @indent
  (#has-parent? @indent "source_file")
  (#match? @indent "^[(][^\n]"))

[
  (block_comment)
  (string)
] @opaque
