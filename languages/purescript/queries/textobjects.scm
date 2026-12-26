; From Helix (MPL-2.0).

(function
  rhs: (_) @function.inside) @function.around

(exp_lambda) @function.around

[
  (data)
  (newtype)
  (type_alias)
] @class.around

(class_declaration
  (class_body)? @class.inside) @class.around

(patterns
  (_) @parameter.inside @parameter.around)

((exp_array
  (_) @entry.inside @entry.around
  .
  (comma)? @entry.around)
  (#not-kind-eq? @entry.inside "comma"))

(record_field) @entry.inside @entry.around

(data_constructor) @entry.inside @entry.around

(alt) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
