(action_block
  (action) @function.inside) @function.around

(macro_definition
  body: (_) @function.inside) @function.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(macro_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(indexes_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(record_expression
  ((record
    "="
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(config_block
  ((config_assignment
    value: (_) @entry.inside)
    .
    ";"? @entry.around) @entry.around)

[
  (block_comment)
  (line_comment)
] @comment.inside

(block_comment) @comment.around

(line_comment)+ @comment.around
