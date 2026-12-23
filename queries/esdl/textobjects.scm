(function) @function.around

[
  (object_type
    (declarations) @class.inside)
  (scalar_type_def
    (declarations)? @class.inside)
] @class.around

(property) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
