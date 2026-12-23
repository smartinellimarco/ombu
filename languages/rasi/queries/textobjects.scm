(rule_set
  body: (_) @function.inside) @function.around

(media_statement
  body: (_) @class.inside) @class.around

(declaration
  ":"
  (_)+ @entry.inside) @entry.around

(list_value
  ((identifier) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
