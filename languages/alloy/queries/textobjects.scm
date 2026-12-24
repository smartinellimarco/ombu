(block
  "{"
  .
  (_)* @class.inside
  "}") @class.around

(attribute
  value: (_) @entry.inside) @entry.around

(entry
  value: (_) @entry.inside) @entry.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
