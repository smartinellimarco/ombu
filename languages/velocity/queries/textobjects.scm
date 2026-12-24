(macro_directive
  body: (_)? @function.inside) @function.around

(parameter) @parameter.inside @parameter.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(pair
  value: (_) @entry.inside) @entry.around

[
  (block_comment)
  (comment)
] @comment.inside

(block_comment) @comment.around

(comment)+ @comment.around
