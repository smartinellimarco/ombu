[
  (block_action)
  (define_action)
  (if_action)
  (range_action)
  (with_action)
] @indent.always

[
  (function_call)
  (method_call)
  (parenthesized_pipeline)
  (template_action)
] @indent

")" @outdent

(template_action
  [
    "-}}"
    "}}"
  ] @outdent)

; The braces open the line
([
  "{{"
  "{{-"
] @outdent
  .
  [
    "else"
    "end"
  ])

(comment) @opaque
