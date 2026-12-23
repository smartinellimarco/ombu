; From Helix (MPL-2.0).

(section
  (property)* @class.inside) @class.around

(attribute
  (_) @parameter.inside
  .) @parameter.around

[
  (pair
    (_) @entry.inside
    .)
  (property
    (_) @entry.inside
    .)
] @entry.around

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
