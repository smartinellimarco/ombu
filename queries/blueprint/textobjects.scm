[
  (template_definition
    (block) @class.inside)
  (object_definition
    (block) @class.inside)
] @class.around

(menu_definition) @class.around

[
  (property_definition)
  (signal_binding)
] @entry.around

(property_definition
  (property_name)
  ":"
  .
  (_) @entry.inside)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
