; From Helix (MPL-2.0).

[
  (anonymous_matrix_lambda_expression)
  (arguments)
  (array_expression)
  (block_expression)
  (case_clause)
  (derive_directive)
  (enum_constructor_payload)
  (import_declaration)
  (lexmatch_case_clause)
  (lexmatch_expression)
  (lexscan_case_clause)
  (lexscan_expression)
  (map_expression)
  (match_expression)
  (noraise_clause)
  (package_apply_statement)
  (parameters)
  (parenthesized_expression)
  (parenthesized_type)
  (struct_expression)
  (trait_method_declaration)
  (trait_method_extension)
  (try_catch_clause)
  (tuple_expression)
  (tuple_pattern)
  (tuple_type)
  (type_arguments)
  (type_parameters)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; is (a
; | b)
(parenthesized_pattern
  "(" @opener
  .
  (or_pattern))

; What comes before a definition, as its attributes, stays in its column
(enum_definition
  "{" @anchor) @indent

(error_type_definition
  "{" @anchor) @indent

(struct_definition
  "{" @anchor) @indent

(trait_definition
  "{" @anchor) @indent

; The source of what is of another language goes below its `=`
(function_definition
  "=" @anchor
  (external_source)) @indent

; a
; .b(
;   c,
; )
(dot_apply_expression
  "(" @anchor) @indent

(dot_dot_apply_expression
  "(" @anchor) @indent

; let a = b &&
;   c
((binary_expression
  (_)
  [
    "!="
    "%"
    "&"
    "&&"
    "*"
    "+"
    "-"
    "/"
    "<"
    "<<"
    "<="
    "=="
    ">"
    ">="
    ">>"
    "^"
    "|"
    "||"
  ] @_sign
  (_) @_right) @indent
  (#not-same-line? @_sign @_right)
  (#not-has-parent? @indent "binary_expression" "block_expression" "parenthesized_expression"))

; let a = b
;   .c()
([
  (dot_apply_expression
    (_) @_object
    .
    (dot_identifier) @_dot)
  (is_expression
    (_) @_object
    "is" @_dot)
] @indent
  (#not-same-line? @_object @_dot)
  (#not-has-parent? @indent
    "block_expression" "dot_apply_expression" "dot_dot_apply_expression"))

((append_expression
  "<+" @_sign
  .
  [
    (block_comment)
    (comment)
  ]*
  .
  (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; if a &&
;   b {
;   c
; }
([
  (for_expression
    (block_expression) @align @indent.always)
  (for_in_expression
    (block_expression) @align @indent.always)
  (guard_else_expression
    (block_expression) @align @indent.always)
  (if_expression
    (block_expression) @align @indent.always)
  (while_expression
    (block_expression) @align @indent.always)
] @anchor
  (#not-same-line? @anchor @align))

; What is left open
(ERROR
  [
    "&&"
    "->"
    "="
    "=>"
    "|>"
    "||"
  ] @indent @extend)

(block_comment) @opaque
