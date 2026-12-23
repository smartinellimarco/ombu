[
  (atomic_function
    body: _+ @function.inside)
  (function
    body: _+ @function.inside)
  (lambda
    body: (_) @function.inside)
] @function.around

(argument_list
  argument: (_) @parameter.inside @parameter.around)

[
  (lambda_parameters
    (identifier) @parameter.inside @parameter.around)
  (parameters
    (identifier) @parameter.inside @parameter.around)
  (qualified_parameters
    [
      (identifier)
      (qualified_identifier)
    ] @parameter.inside @parameter.around)
]

(record_entry
  right: (_) @entry.inside) @entry.around

(list_expression
  (_) @entry.inside @entry.around)

(comment)+ @comment.inside @comment.around
