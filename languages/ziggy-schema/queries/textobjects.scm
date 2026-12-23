[
  (struct
    "{"
    _* @class.inside
    "}")
  (union
    "{"
    _* @class.inside
    "}")
] @class.around

[
  (struct_field
    value: (_) @entry.inside)
  (union_field
    value: (_)? @entry.inside)
] @entry.around

(doc_comment) @comment.inside @comment.around
