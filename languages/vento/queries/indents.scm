[
  (default_block)
  (export_block)
  (for_block)
  (fragment_block)
  (function_block)
  (if_block)
  (layout_block)
  (set_block)
  (slot_block)
] @indent.always

[
  (default_tag_end)
  (else_if_tag)
  (else_tag)
  (export_tag_end)
  (for_tag_end)
  (fragment_tag_end)
  (function_tag_end)
  (if_tag_end)
  (layout_tag_end)
  (set_tag_end)
  (slot_tag_end)
] @outdent

; What is left open
(ERROR
  [
    (for_tag_start)
    (if_tag_start)
  ] @opener) @indent @extend

(comment_tag) @opaque
