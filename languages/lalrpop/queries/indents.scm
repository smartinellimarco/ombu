[
  (attribute)
  (enum)
  (enum_pattern)
  (extern)
  (generic_type)
  (macro_call)
  (nonterminal)
  (struct_pattern)
  (where_clause)
] @indent

(alternative
  (action) @indent)

; What is left open
(ERROR
  [
    "="
    "=>"
  ] @indent @extend)

(_
  "=>" @indent @extend .)

(block_comment) @opaque
