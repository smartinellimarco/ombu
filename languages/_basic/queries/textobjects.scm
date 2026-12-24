(procedure
  body: (block) @function.inside) @function.around

(procedure) @function.around

(type_definition
  body: (type_body) @class.inside) @class.around

(parameters
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around

(type_body
  (field_declaration) @entry.inside @entry.around)

(data_statement
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)
