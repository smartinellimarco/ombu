(triple
  (property_list) @class.inside) @class.around

(property_list
  ((property
    (object_list) @entry.inside)
    .
    ";"? @entry.around) @entry.around)

(object_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
