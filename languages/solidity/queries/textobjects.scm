; From Helix (MPL-2.0).

(contract_declaration
  body: (_) @class.inside) @class.around

(interface_declaration
  body: (_) @class.inside) @class.around

(library_declaration
  body: (_) @class.inside) @class.around

(struct_declaration
  body: (_) @class.inside) @class.around

(enum_declaration
  body: (_) @class.inside) @class.around

(function_definition
  body: (_)? @function.inside) @function.around

(constructor_definition
  body: (_) @function.inside) @function.around

(fallback_receive_definition
  body: (_)? @function.inside) @function.around

(modifier_definition
  body: (_)? @function.inside) @function.around

(yul_function_definition
  (yul_block) @function.inside) @function.around

(function_definition
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(constructor_definition
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(modifier_definition
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(event_definition
  ((event_parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(error_declaration
  ((error_parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_expression
  ((call_argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(emit_statement
  ((call_argument) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(return_type_definition
  ((parameter) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enum_body
  ((enum_value) @entry.inside
    .
    ","? @entry.around) @entry.around)

(struct_member) @entry.inside @entry.around

(call_struct_argument
  value: (_) @entry.inside) @entry.around

(struct_field_assignment
  value: (_) @entry.inside) @entry.around

(inline_array_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
