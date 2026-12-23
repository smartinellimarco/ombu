; From Helix (MPL-2.0).

(function_decl
  body: (_)? @function.inside) @function.around

(struct_decl
  body: (_)? @class.inside) @class.around

(struct_member) @entry.inside @entry.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(param_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(template_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
