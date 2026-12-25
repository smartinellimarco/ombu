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
    "#macro"
    "asm"
    "constructor"
    "destructor"
    "enum"
    "function"
    "namespace"
    "operator"
    "property"
    "scope"
    "sub"
    "type"
    "union"
    "with"
    (do_clause)
    (for_clause)
    (if_clause)
    (select_clause)
    (while_clause)
  ] @opener) @indent @extend

(comment) @opaque
