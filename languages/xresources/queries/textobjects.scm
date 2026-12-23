(define_function_directive
  value: (_)? @function.inside) @function.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

[
  (define_directive
    value: (_) @entry.inside)
  (resource
    value: (_) @entry.inside)
] @entry.around

[
  (comment)
  (preprocessor_comment)
] @comment.inside

[
  (comment)
  (preprocessor_comment)
]+ @comment.around
