(block_statement
  body: (block
    "{"
    _+ @class.inside
    "}")) @class.around

(assignment
  value: (value) @entry.inside) @entry.around

(multiline_assignment
  value: (value) @entry.inside) @entry.around

(arguments
  [
    (_)
    (constant)
  ] @parameter.inside @parameter.around)

(comment)+ @comment.inside @comment.around
