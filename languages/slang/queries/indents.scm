; inherits: hlsl

[
  (accessor_list)
  (asm_block)
] @indent

; The conditions of a type go one level in from its start
((_
  (where_clause) @indent) @anchor
  (#not-same-line? @anchor @indent))

((for_in_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "compound_statement"))
