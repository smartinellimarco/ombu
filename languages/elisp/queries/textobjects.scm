(function_definition) @function.around

(macro_definition) @function.around

(function_definition
  parameters: (list)
  .
  (_) @function.inside)

(function_definition
  parameters: (list
    (symbol) @parameter.inside @parameter.around))

(macro_definition
  parameters: (list
    (symbol) @parameter.inside @parameter.around))

(list
  (_) @entry.inside @entry.around)

(vector
  (_) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
