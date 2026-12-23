[
  (function_definition
    parameters: (_)
    .
    (_)* @function.inside)
  (lambda_stmt
    parameters: (_)
    .
    (_)* @function.inside)
  (macro_definition
    parameters: (_)
    .
    (_)* @function.inside)
] @function.around

(parameters
  (_) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
