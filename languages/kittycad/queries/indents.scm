[
  (annotation)
  (fn_call)
  (fn_definition)
  (if_expr)
  (sketch_block)
] @indent

; |> goes below what it takes
(variable_declaration
  (non_fn_definition
    (binary_expr) @indent))

(return_stmt
  (binary_expr) @indent)

(comment) @opaque
