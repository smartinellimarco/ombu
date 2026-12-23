[
  (template_definition
    (block) @class.inside)
  (object_definition
    (block) @class.inside)
  (menu_definition
    (menu_block) @class.inside)
] @class.around

[
  (property_definition)
  (signal_binding)
] @entry.around

(property_definition
  ":"
  .
  (_) @entry.inside)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
