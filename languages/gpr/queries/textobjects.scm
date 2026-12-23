[
  (package_declaration)
  (project_declaration)
] @class.around

[
  (attribute_declaration
    value: (_) @entry.inside)
  (variable_declaration
    (expression) @entry.inside)
] @entry.around

(expression_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
