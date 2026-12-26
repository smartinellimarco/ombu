(function_definition
  body: (_)* @function.inside) @function.around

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

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(dictionary_entry
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
