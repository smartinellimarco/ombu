(group) @class.around

(group
  (header)
  .
  (_)+ @class.inside)

(entry
  value: (_) @entry.inside) @entry.around

(list
  ((string) @entry.inside
    .
    ";"? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
