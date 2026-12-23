(dictionary
  body: (block
    "{"
    _+ @class.inside
    "}")) @class.around

(entry
  name: (_)
  value: (_)+ @entry.inside) @entry.around

(list
  (_) @entry.inside @entry.around)

(comment)+ @comment.inside @comment.around
