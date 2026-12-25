; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (block)
  (case_block)
  (case_clause)
  (class_parameters)
  (enum_body)
  (enumerators)
  (parameters)
  (parenthesized_expression)
  (template_body)
  (tuple_expression)
  (type_arguments)
  (type_parameters)
  (with_template_body)
] @indent

[
  ")"
  "]"
  "}"
  (end_marker)
] @outdent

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
    "="
    "=>"
    "catch"
    "else"
    "match"
    "then"
    "try"
    "yield"
  ] @indent @extend)
