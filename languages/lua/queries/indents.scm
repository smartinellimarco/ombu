; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (arguments)
  (do_statement)
  (field)
  (for_statement)
  (function_declaration)
  (function_definition)
  (if_statement)
  (repeat_statement)
  (while_statement)
] @indent

[
  "end"
  "until"
  "else"
  "elseif"
] @outdent

; if
;   a
;   or b
; then
(if_statement
  "then" @outdent)

(elseif_statement
  "then" @outdent)

(for_statement
  "do" @outdent)

(while_statement
  "do" @outdent)

; a =
;   b,
;   c
(assignment_statement
  "=" @anchor
  (expression_list) @indent)

(return_statement
  "return" @anchor
  (expression_list) @indent)

; a = b
;   or c
((binary_expression) @indent
  (#not-has-parent? @indent
    "binary_expression" "elseif_statement" "if_statement" "parenthesized_expression" "repeat_statement"
    "while_statement"))

; a = b
;     and c
;   or d
((binary_expression
  (binary_expression
    operator: _ @_operator) @indent.always
  operator: _ @_above)
  (#kind-eq? @_above "or")
  (#kind-eq? @_operator "and"))

((binary_expression
  operator: _ @_above
  (binary_expression
    operator: _ @_operator) @indent.always)
  (#kind-eq? @_above "or")
  (#kind-eq? @_operator "and"))

; a
;     == b
;   and c
((binary_expression
  operator: _ @_above
  (binary_expression
    operator: _ @_operator) @indent.always)
  (#kind-eq? @_above "and" "or")
  (#not-kind-eq? @_operator "and" "or"))

; a
;   :b()
;   :c()
([
  (bracket_index_expression)
  (dot_index_expression)
  (function_call)
  (method_index_expression)
] @indent
  (#breaks-in? @indent "dot_index_expression" "method_index_expression"))

; What is left open
(ERROR
  [
    "do"
    "for"
    "function"
    "if"
    "repeat"
    "while"
  ] @opener) @indent @extend

(ERROR
  "=" @indent @extend)

(ERROR
  .
  "," @indent @extend
  .)

((ERROR
  (variable_list) @_before
  .
  "="
  .
  (_) @_value
  .
  "," @indent @extend
  .)
  (#not-kind-eq? @_value "field"))

((ERROR
  "return" @_before
  .
  (_) @_value
  .
  "," @indent @extend
  .)
  (#not-kind-eq? @_value "field"))

(ERROR
  [
    ".."
    "and"
    "or"
  ] @indent @extend
  .)

[
  (string)
  (comment)
] @opaque
