; From Helix (MPL-2.0).

(type_definition) @class.around

[
  (enum_values_definition)
  (fields_definition)
  (input_fields_definition)
] @class.inside

(operation_definition
  (selection_set) @function.inside) @function.around

(fragment_definition
  (selection_set) @function.inside) @function.around

(arguments
  (argument) @parameter.inside @parameter.around)

(arguments_definition
  (input_value_definition) @parameter.inside @parameter.around)

(variable_definition) @parameter.inside @parameter.around

[
  (enum_value_definition)
  (field_definition)
] @entry.inside @entry.around

(input_fields_definition
  (input_value_definition) @entry.inside @entry.around)

(field) @entry.around

(field
  (selection_set) @entry.inside)

(comment) @comment.inside

(comment)+ @comment.around
