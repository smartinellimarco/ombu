; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (case_clause)
  (class_parameters)
  (enum_body)
  (enumerators)
  (template_body)
  (with_template_body)
] @indent

(end_marker) @outdent

[
  (block_comment)
  (interpolated_string)
  (string)
] @opaque

; Without braces, what is deeper goes on
((indented_block) @extend
  (#not-has-parent? @extend "lambda_expression"))

(indented_cases) @extend

(template_body
  .
  ":") @extend

; What goes below a `case`, before it has anything
(case_clause
  "=>" @indent @extend)

(match_expression
  body: (indented_cases) @indent) @anchor

([
  (function_definition
    "=" @_sign
    body: (_) @_value)
  (given_definition
    "=" @_sign
    body: (_) @_value)
  (val_definition
    "=" @_sign
    value: (_) @_value)
  (var_definition
    "=" @_sign
    value: (_) @_value)
] @indent
  (#not-same-line? @_sign @_value))

; A body of one statement, without braces
(if_expression
  consequence: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(if_expression
  alternative: (_) @indent
  (#not-kind-eq? @indent "block" "if_expression")) @anchor

(while_expression
  body: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(for_expression
  body: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(try_expression
  body: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

(extension_definition
  body: (_) @indent
  (#not-kind-eq? @indent "block")) @anchor

; a
;   .b()
;   .c()
([
  (call_expression)
  (field_expression)
  (generic_function)
] @indent
  (#breaks-in? @indent "field_expression"))

; What is left open
(ERROR
  [
    "if"
    "while"
  ] @anchor
  .
  (parenthesized_expression
    ")" @indent @extend .) .)

(ERROR
  "for" @anchor
  .
  "("
  ")" @indent @extend .)

(ERROR
  [
    "="
    "=>"
    "catch"
    "else"
    "match"
    "then"
    "try"
    "yield"
  ] @indent @extend)

; trait A
;     extends B
;     with C {
;   def d: E
; }
(_
  [
    "class"
    "object"
    "trait"
  ] @anchor
  (extends_clause) @indent.twice)

((_
  [
    "class"
    "object"
    "trait"
  ] @anchor
  (extends_clause) @indent.twice @extend .)
  (#first-on-line? @extend))

([
  (class_definition
    name: (_) .)
  (object_definition
    name: (_) .)
  (trait_definition
    name: (_) .)
] @indent.twice @extend
  (#not-match? @indent.twice "^case\\b"))

(ERROR
  [
    "extends"
    "with"
  ] @indent.twice @extend .)
