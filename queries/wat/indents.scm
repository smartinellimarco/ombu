[
  (block_block)
  (block_if)
  (block_loop)
  (expr)
  (module)
] @indent

[
  ")"
  "else"
  "end"
] @outdent

[
  (module_field_data)
  (module_field_elem)
  (module_field_func)
  (module_field_global)
  (module_field_import)
  (module_field_type)
] @indent

; (then …) and (else …)
(if_block) @indent.always

(if_block
  "(" @outdent
  .
  [
    "else"
    "then"
  ])

(comment_block) @opaque
