(block
  "{"
  .
  (_)* @class.inside
  "}") @class.around

(attribute
  value: (_) @entry.inside) @entry.around

(function
  name: (_)
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
