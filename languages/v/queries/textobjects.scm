; From Helix (MPL-2.0).

((function_declaration
  name: (identifier) @_name
  body: (block)? @test.inside) @test.around
  (#match? @_name "^test_"))

(function_declaration
  body: (block)? @function.inside) @function.around

(function_literal
  body: (block)? @function.inside) @function.around

(short_lambda
  body: (_) @function.inside) @function.around

(struct_declaration
  body: (_) @class.inside) @class.around

(enum_declaration
  body: (_) @class.inside) @class.around

(interface_declaration
  body: (_) @class.inside) @class.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(field_declaration) @entry.inside @entry.around

(embedded_type) @entry.inside @entry.around

(enum_member) @entry.inside @entry.around

(keyed_element
  value: (_) @entry.inside) @entry.around

(map_element
  value: (_) @entry.inside) @entry.around

(array_creation
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
