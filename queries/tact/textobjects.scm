; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(asm_function
  body: (_) @function.inside) @function.around

(bounced_function
  body: (_) @function.inside) @function.around

(external_function
  body: (_) @function.inside) @function.around

(global_function
  body: (_) @function.inside) @function.around

(init_function
  body: (_) @function.inside) @function.around

(receive_function
  body: (_) @function.inside) @function.around

(storage_function
  body: (_) @function.inside) @function.around

(contract
  body: (_) @class.inside) @class.around

(message
  body: (_) @class.inside) @class.around

(struct
  body: (_) @class.inside) @class.around

(trait
  body: (_) @class.inside) @class.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(instance_argument_list
  ((instance_argument) @entry.around
    .
    ","? @entry.around))

(instance_argument
  value: (_) @entry.inside)

(field
  type: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
