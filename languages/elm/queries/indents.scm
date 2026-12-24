; What hangs from its sign
(value_declaration
  (eq) @anchor
  body: (_) @indent)

(case_of_branch
  (arrow) @anchor
  expr: (_) @indent)

(anonymous_function_expr
  (arrow) @anchor
  expr: (_) @indent)

(if_else_expr
  "then" @anchor
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @indent)

(if_else_expr
  "else" @anchor
  .
  [
    (block_comment)
    (line_comment)
  ]*
  .
  (_) @indent)

(field
  (eq) @anchor
  .
  [
    (block_comment)
    (line_comment)
  ]*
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

; What is left open
(ERROR
  [
    "else"
    "let"
    "then"
    (arrow)
    (eq)
    (of)
  ] @indent @extend)

(ERROR
  (type) @opener
  .
  (upper_case_identifier) @indent @extend)

; `[ a` has the next one below, as `, b`
(ERROR
  [
    "["
    "{"
  ] @opener) @indent.none

(block_comment) @opaque
