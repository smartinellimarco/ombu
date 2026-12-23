(comment) @comment.inside

(comment)+ @comment.around

[
  (function_definition
    body: (_)? @function.inside)
  (python_function
    body: (_)? @function.inside)
] @function.around

(variable_assignment
  value: (_) @entry.inside) @entry.around

(string
  (_) @entry.inside @entry.around)
