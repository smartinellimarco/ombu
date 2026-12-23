; From Helix (MPL-2.0).

(model_declaration
  (statement_block) @class.inside) @class.around

(view_declaration
  (statement_block) @class.inside) @class.around

(type_declaration
  (statement_block) @class.inside) @class.around

(datasource_declaration
  (statement_block) @class.inside) @class.around

(generator_declaration
  (statement_block) @class.inside) @class.around

(enum_declaration
  (enum_block) @class.inside) @class.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(column_declaration) @entry.inside @entry.around

(enumeral) @entry.inside @entry.around

(assignment_expression
  (_)
  .
  (_) @entry.inside) @entry.around

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around

(developer_comment) @comment.inside @comment.around
