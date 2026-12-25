[
  (attribute)
  (enum)
  (enum_pattern)
  (extern)
  (generic_type)
  (macro_call)
  (nonterminal)
  (struct_pattern)
  (type_parameters)
  (where_clause)
] @indent

(alternative
  (action) @indent)

">" @outdent

; What is left open
(ERROR
  [
    "="
    "=>"
  ] @indent @extend)

(_
  "=>" @indent @extend .)

(block_comment) @opaque
