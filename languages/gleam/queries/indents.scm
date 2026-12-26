; From nvim-treesitter (Apache-2.0).

[
  (bit_array)
  (case)
  (constant)
  (external_function)
  (record_update_arguments)
  (todo)
  (tuple)
  (tuple_pattern)
  (tuple_type)
  (type_alias)
  (type_definition)
] @indent

">>" @outdent

((case_clause
  "->" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((binary_expression
  operator: _ @_operator) @indent
  (#not-any-of? @_operator "|>" "<>")
  (#not-has-parent? @indent "let" "case_clause"))

((let
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

(string) @opaque

; What is left open
(ERROR
  [
    "!="
    "&&"
    "*"
    "+"
    "-"
    "->"
    "/"
    "<"
    "<="
    "<>"
    "="
    "=="
    ">"
    ">="
    "|>"
    "||"
  ] @indent @extend)

; if a
;     || b {
(ERROR
  [
    "case"
  ] @opener
  .
  (_) @_condition
  .
  "{" @closer)
