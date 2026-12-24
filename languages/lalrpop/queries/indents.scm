[
  (alternatives)
  (attribute)
  (enum)
  (enum_pattern)
  (extern)
  (generic_type)
  (group)
  (macro_call)
  (match_block)
  (nonterminal)
  (parameters)
  (struct_pattern)
  (tuple_pattern)
  (tuple_type)
  (type_parameters)
  (where_clause)
] @indent

(alternative
  (action) @indent)

[
  ")"
  ">"
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "="
    "=>"
  ] @indent @extend)

(_
  "=>" @indent @extend .)

(block_comment) @opaque
