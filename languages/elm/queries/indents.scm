; What hangs from its sign
(value_declaration
  (eq) @anchor
  .
  body: (_) @indent)

(case_of_branch
  (arrow) @anchor
  .
  expr: (_) @indent)

(anonymous_function_expr
  (arrow) @anchor
  .
  expr: (_) @indent)

(if_else_expr
  "then" @anchor
  .
  (_) @indent)

(if_else_expr
  "else" @anchor
  .
  (_) @indent)

(field
  (eq) @anchor
  .
  (_) @indent)

(let_in_expr
  "let" @anchor
  valueDeclaration: (_) @indent)

(case_of_expr
  (of) @anchor
  branch: (_) @indent)

[
  (bin_op_expr)
  (function_call_expr)
  (parenthesized_expr)
  (port_annotation)
  (type_alias_declaration)
  (type_annotation)
  (type_declaration)
] @indent

; [ a
; , b
; ]
(list_expr
  "[" @anchor) @align

(exposing_list
  "(" @anchor) @align

(record_expr
  "{" @anchor) @align

(record_type
  "{" @anchor) @align

(tuple_expr
  "(" @anchor) @align


[
  ")"
  "]"
  "}"
] @outdent

(block_comment) @opaque
