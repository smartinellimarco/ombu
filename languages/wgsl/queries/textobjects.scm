; From Helix (MPL-2.0).

(function_declaration
  body: (_) @function.inside) @function.around

(struct_declaration) @class.around

(parameter) @parameter.inside @parameter.around

(argument_list_expression
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(struct_member) @entry.inside @entry.around

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
