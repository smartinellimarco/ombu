; From Helix (MPL-2.0).

[
  (enum_struct
    "{"
    .
    (_)* @class.inside
    "}")
  (methodmap
    "{"
    .
    (_)* @class.inside
    "}")
  (struct
    "{"
    .
    (_)* @class.inside
    "}")
  (typeset
    "{"
    .
    (_)* @class.inside
    "}")
] @class.around

(enum
  entries: (_) @class.inside) @class.around

(function_definition
  body: (_)? @function.inside) @function.around

(enum_struct_method
  body: (_)? @function.inside) @function.around

(methodmap_method
  body: (_)? @function.inside) @function.around

(methodmap_method_constructor
  body: (_)? @function.inside) @function.around

(methodmap_method_destructor
  body: (_)? @function.inside) @function.around

(methodmap_property_method
  body: (_)? @function.inside) @function.around

(call_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_declarations
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enum_entries
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(struct_constructor
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
