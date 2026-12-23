[
  (class_definition
    (block
      "{"
      .
      (_)* @class.inside
      "}"))
  (node_definition
    (block
      "{"
      .
      (_)* @class.inside
      "}"))
  (resource_declaration
    title: (_)
    (attribute)* @class.inside)
] @class.around

[
  (defined_resource_type
    (block
      "{"
      .
      (_)* @function.inside
      "}"))
  (function_declaration
    (block
      "{"
      .
      (_)* @function.inside
      "}"))
] @function.around

(attribute
  value: (_) @entry.inside) @entry.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(hash
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
