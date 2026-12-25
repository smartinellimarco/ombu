; inherits: _basic

[
  (asm_block)
  (enum_definition)
  (extern_block)
  (namespace)
  (scope_block)
  (with_block)
] @indent

(access_label) @outdent

; What is left open
(ERROR
  [
    "asm"
    "enum"
    "function"
    "namespace"
    "sub"
    "type"
    "union"
    (do_clause)
    (for_clause)
    (if_clause)
    (while_clause)
  ] @opener) @indent @extend

(comment) @opaque
