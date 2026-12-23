(module_field_func
  (instr_list) @function.inside) @function.around

(module
  (module_field)+ @class.inside) @class.around

[
  (func_type_params_one)
  (func_type_params_many)
] @parameter.inside @parameter.around

(comment_line) @comment.inside

(comment_line)+ @comment.around

(comment_block) @comment.inside @comment.around
