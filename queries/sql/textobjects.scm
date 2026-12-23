; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(statement) @function.around

(create_function
  (function_body) @function.inside)

(create_table
  (column_definitions) @class.inside) @class.around

(list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(invocation
  parameter: (_) @parameter.inside @parameter.around)

(column_definition) @entry.inside @entry.around

[
  (comment)
  (marginalia)
] @comment.inside

(comment)+ @comment.around

(marginalia) @comment.around
