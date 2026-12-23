(service
  body: (_) @class.inside) @class.around

(data
  body: (_) @class.inside) @class.around

(enum
  body: (_) @class.inside) @class.around

(errors
  body: (_) @class.inside) @class.around

(method
  request: (_) @function.inside
  response: (_) @function.inside) @function.around

(field
  type: (_) @entry.inside) @entry.around

(values
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(attribute_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

[
  (comment)
  (doc_comment)
] @comment.inside

(comment)+ @comment.around

(doc_comment)+ @comment.around
