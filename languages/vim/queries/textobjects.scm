(function_definition
  (body)? @function.inside) @function.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_expression
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around
  ")")

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(dictionary_entry
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
