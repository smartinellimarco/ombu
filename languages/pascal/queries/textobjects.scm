(procedure_definition
  body: (_) @function.inside) @function.around

(anonymous_procedure
  body: (_) @function.inside) @function.around

(procedure_declaration) @function.around

(type_declaration
  type: [
    (class_type)
    (helper_type)
    (interface_type)
    (record_type)
  ] @class.inside) @class.around

(parameters
  ((parameter) @parameter.inside
    .
    ";"? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(field_declaration) @entry.inside @entry.around

(enum_value) @entry.inside @entry.around

(field_constant) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
