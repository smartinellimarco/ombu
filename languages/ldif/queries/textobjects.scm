(record) @class.around

(record
  (name)
  .
  (_)+ @class.inside)

[
  (attribute)
  (modification)
  (name_part)
] @entry.around

(attribute
  value: _ @entry.inside)

(name_part
  value: _ @entry.inside)

(comment) @comment.inside

(comment)+ @comment.around
