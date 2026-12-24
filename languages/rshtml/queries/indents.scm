[
  (component_tag)
  (for_stmt)
  (if_stmt)
  (rust_block)
  (template_params)
  (while_stmt)
] @indent

[
  (close_brace)
  (close_paren)
  (tag_end_open)
] @outdent

; What is left open
(ERROR
  (open_brace) @opener) @indent @extend
