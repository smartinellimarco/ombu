; From Helix (MPL-2.0).

[
  (anonymous_matrix_lambda_expression)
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
  (match_expression)
  (noraise_clause)
  (package_apply_statement)
  (struct_expression)
  (trait_method_declaration)
  (trait_method_extension)
  (try_catch_clause)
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
  (#not-first-on-line? @indent)
  (#not-has-parent? @indent "binary_expression" "parenthesized_expression"))

; let a = b
;   .c()
([
  (dot_apply_expression)
  (is_expression)
] @indent
  (#breaks-in? @indent)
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
    "->"
    "="
    "=>"
    "match"
    "return"
    "|>"
    (assign_operator)
  ] @indent @extend)

; guard a
;   is B(c)
(ERROR
  [
    "guard"
    "guard!"
    "if"
  ] @opener
  .
  (_) .) @indent @extend

; let a = b ||
;   c ||
((ERROR
  (_) @anchor
  .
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
  ] @indent @extend)
  (#not-first-on-line? @anchor))

((guard_expression) @indent @extend
  (#match? @indent "^guard!?\\s+[\\w.]+$"))

((guard_expression) @indent @extend
  (#not-match? @indent "^guard!|\\s(is|else)\\s"))

; #|a
; #|b
(multiline_string_literal) @extend

(block_comment) @opaque

; if a
;     || b {
(ERROR
  [
    "if"
    "in"
    "match"
    "while"
  ] @opener
  .
  (_) @_condition
  .
  "{" @closer)
