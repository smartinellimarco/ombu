(funcdef
  (block) @function.inside) @function.around

(entry
  (block) @function.inside) @function.around

(exit
  (block) @function.inside) @function.around

(transition
  (block) @function.inside) @function.around

(state
  (state_block) @class.inside) @class.around

(state_set) @class.around

(structdef
  body: (field_declaration_list) @class.inside) @class.around

(function_declarator
  ((param_decl) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(init_expr
  "{"
  ((init_expr) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
