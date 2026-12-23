(entity_definition
  (entity_body)? @class.inside) @class.around

(field_definition
  type: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
