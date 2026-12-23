; From Helix (MPL-2.0).

(class_def
  body: (_) @class.inside) @class.around

(struct_def
  body: (_) @class.inside) @class.around

(c_struct_def
  body: (_) @class.inside) @class.around

(module_def
  body: (_) @class.inside) @class.around

(lib_def
  body: (_) @class.inside) @class.around

(enum_def
  body: (_) @class.inside) @class.around

(method_def
  body: (_)? @function.inside) @function.around

(macro_def
  body: (_)? @function.inside) @function.around

(fun_def
  body: (_)? @function.inside) @function.around

(block
  body: (_)? @function.inside) @function.around

(param_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(hash_entry
  (_)
  .
  (_) @entry.inside) @entry.around

(named_tuple
  (named_expr
    name: (_)
    (_) @entry.inside) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
