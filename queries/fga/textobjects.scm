; From Helix (MPL-2.0).

(type_declaration
  (relations)? @class.inside) @class.around

(condition_declaration
  body: (_) @function.inside) @function.around

(definition
  value: (_) @entry.inside) @entry.around

(condition_declaration
  ((param) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(direct_relationship
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
