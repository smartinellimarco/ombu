(func_definition
  body: (_) @function.inside) @function.around

(macro_declaration
  body: (_) @function.inside) @function.around

(lambda_expr) @function.around

(struct_declaration
  body: (_) @class.inside) @class.around

(bitstruct_declaration
  body: (_) @class.inside) @class.around

(enum_declaration
  body: (_) @class.inside) @class.around

(interface_declaration
  body: (_) @class.inside) @class.around

(func_param_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(macro_param_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_arg_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(enum_param_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(generic_param_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(generic_arg_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(initializer_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enum_body
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(struct_member_declaration) @entry.inside @entry.around

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around

(doc_comment) @comment.inside @comment.around
