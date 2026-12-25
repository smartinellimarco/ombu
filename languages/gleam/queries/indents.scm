; From nvim-treesitter (Apache-2.0).

[
  (arguments)
  (bit_array)
  (block)
  (case)
  (constant)
  (data_constructor_arguments)
  (external_function)
  (function_parameter_types)
  (function_parameters)
  (list)
  (list_pattern)
  (record_pattern_arguments)
  (record_update_arguments)
  (todo)
  (tuple)
  (tuple_pattern)
  (tuple_type)
  (type_alias)
  (type_arguments)
  (type_definition)
  (unqualified_imports)
] @indent

[
  ")"
  ">>"
  "]"
  "}"
] @outdent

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
