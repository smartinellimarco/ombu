[
  (enum_definition)
  (exception_definition)
  (interaction_definition)
  (senum_definition)
  (service_definition)
  (struct_definition)
  (union_definition)
] @class.around

[
  (enum_definition
    "{"
    (_)* @class.inside
    "}")
  (exception_definition
    "{"
    (_)* @class.inside
    "}")
  (interaction_definition
    "{"
    (_)* @class.inside
    "}")
  (service_definition
    "{"
    (_)* @class.inside
    "}")
  (struct_definition
    "{"
    (_)* @class.inside
    "}")
  (union_definition
    "{"
    (_)* @class.inside
    "}")
]

(function_definition) @function.around

(field) @entry.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
