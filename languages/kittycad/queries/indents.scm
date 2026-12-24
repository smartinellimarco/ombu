[
  (annotation)
  (array_expr)
  (fn_call)
  (fn_definition)
  (if_expr)
  (param_list)
  (sketch_block)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; |> goes below what it takes
(variable_declaration
  (non_fn_definition
    (binary_expr) @indent))

(return_stmt
  (binary_expr) @indent)

(comment) @opaque
