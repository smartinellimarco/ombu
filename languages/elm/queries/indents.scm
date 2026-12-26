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
  "if" @anchor
  "else"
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

; a :
;     b
;     ->
;         c
(field_type
  (colon) @anchor
  typeExpression: (_) @indent)

((type_expression
  (arrow) @anchor
  .
  (_) @indent)
  (#first-on-line? @indent))

(let_in_expr
  "let" @anchor
  [
    (type_annotation)
    (value_declaration)
  ] @indent)

(case_of_expr
  (of) @anchor
  branch: (_) @indent)

((case_of_expr
  (case) @anchor
  expr: (_) @indent)
  (#first-on-line? @indent))

[
  (bin_op_expr)
  (function_call_expr)
  (module_declaration)
  (port_annotation)
  (type_alias_declaration)
  (type_annotation)
  (type_declaration)
  (type_ref)
  (union_variant)
] @indent

; [ a
; , b
; ]
(list_expr
  "[" @anchor) @align

(exposing_list
  "(" @anchor) @align

(record_expr
  "{" @anchor
  .
  (field)) @align

; ( { a
;     | b = c
;   }
(record_expr
  baseRecord: (_)) @indent

(record_expr
  "{" @anchor
  baseRecord: (_)
  "}" @align.always)

; (if a then
;     b
;
;  else
;     c
; )
(if_else_expr
  "if" @anchor
  "else" @align.always)

(parenthesized_expr
  "(" @anchor
  ")" @align.always)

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
  [
    (case)
    (colon)
    (exposing)
  ] @indent @extend .)

(ERROR
  (type) @opener
  .
  (upper_case_identifier) @indent @extend)

; `[ a` has the next one below, as `, b`
(ERROR
  [
    "["
    "{"
  ] @opener)

(block_comment) @opaque
