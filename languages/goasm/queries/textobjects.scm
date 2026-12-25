(function
  body: (_) @function.inside) @function.around

[
  (block_comment)
  (comment)
] @comment.inside

(block_comment) @comment.around

(comment)+ @comment.around

(operand) @parameter.inside @parameter.around
