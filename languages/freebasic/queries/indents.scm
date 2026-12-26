; inherits: _basic

[
  (asm_block)
  (enum_definition)
  (extern_block)
  (namespace)
  (preproc_macro)
  (scope_block)
  (with_block)
] @indent

[
  "#endmacro"
  (access_label)
] @outdent

; What is left open
(ERROR
  [
    "#macro"
    "asm"
    "constructor"
    "destructor"
    "enum"
    "extern"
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

; An #endif goes where its #if is
((preproc_condition) @opener @aside
  (#match? @opener "^#[ \\t]*([iI][fF]|[eE][lL][sS][eE])"))

((preproc_condition) @closer @aside
  (#match? @closer "^#[ \\t]*([eE][lL][sS][eE]|[eE][nN][dD])"))
