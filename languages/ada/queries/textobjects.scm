[
  (subprogram_body
    (handled_sequence_of_statements) @function.inside)
  (task_body
    (handled_sequence_of_statements) @function.inside)
] @function.around

(package_body
  (non_empty_declarative_part) @class.inside) @class.around

[
  (package_declaration)
  (generic_package_declaration)
] @class.around

(full_type_declaration
  (record_type_definition
    (record_definition
      (component_list) @class.inside))) @class.around

(actual_parameter_part
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(formal_part
  ((_) @parameter.inside
    .
    ";"? @parameter.around) @parameter.around)

(enumeration_type_definition
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(positional_array_aggregate
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(component_declaration) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
