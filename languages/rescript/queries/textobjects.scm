; From Helix (MPL-2.0).

(function
  body: (block)? @function.inside) @function.around

(module_declaration
  (module_binding
    definition: (_) @class.inside)) @class.around

(type_declaration
  (type_binding
    body: (_) @class.inside)) @class.around

(formal_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(functor_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(record
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(object
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(record_type
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(dict
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(switch_match
  body: (_) @entry.inside) @entry.around

(jsx_attribute) @entry.around

[
  (line_comment)
  (block_comment)
] @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.around
