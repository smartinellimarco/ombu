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
    (resource_body
      (attribute)* @class.inside))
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

[
  (lambda
    ((parameter) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
  (parameter_list
    ((_) @parameter.inside
      .
      ","? @parameter.around) @parameter.around)
]

(function_call
  "("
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
