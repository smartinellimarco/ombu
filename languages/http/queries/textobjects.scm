(section
  [
    (request)
    (response)
  ] @function.inside) @function.around

[
  (header
    value: (_)? @entry.inside)
  (variable_declaration
    value: (_) @entry.inside)
] @entry.around

(comment) @comment.inside

(comment)+ @comment.around
