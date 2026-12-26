; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (asm_statement)
  (match_expression)
  (select_expression)
  (sql_expression)
  (sum_type)
] @indent

((attribute) @indent
  (#not-one-line? @indent))

; a
;	&& b
(binary_expression) @indent

; a
;	.b()
;	.c()
([
  (call_expression)
  (index_expression)
  (selector_expression)
] @indent
  (#breaks-in? @indent "selector_expression"))

; a =
;	b
((assignment_statement
  operator: _ @anchor
  right: (_) @indent)
  (#not-same-line? @anchor @indent))

((const_definition
  "=" @anchor
  value: (_) @indent)
  (#not-same-line? @anchor @indent))

((var_declaration
  ":=" @anchor
  right: (_) @indent)
  (#not-same-line? @anchor @indent))

; ; =r (a)
;   =r (b)
(asm_clause
  ";"
  .
  _ @anchor) @align

[
  ")"
  "]"
  "}"
] @outdent

; mut:
(field_scope) @outdent

; What is left open
((const_definition
  "=" @indent @extend
  (identifier) @_name)
  (#match? @_name "^\\s*$"))

[
  (block_comment)
  (c_string_literal)
  (interpreted_string_literal)
  (raw_string_literal)
] @opaque

; if a
;     || b {
(ERROR
  [
    "for"
    "if"
  ] @_before
  .
  (_) @indent @extend .)

; if a
;     || b {
(ERROR
  [
    "for"
    "if"
    "in"
    "match"
  ] @opener
  .
  (_) @_condition
  .
  "{" @closer)
