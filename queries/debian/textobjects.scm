(stanza
  (field)+ @class.inside) @class.around

(field
  (field_value) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
