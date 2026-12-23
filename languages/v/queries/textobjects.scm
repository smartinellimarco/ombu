; From Helix (MPL-2.0).

((function_declaration
  name: (identifier) @_name
  body: (block)? @test.inside) @test.around
  (#match? @_name "^test"))

(function_declaration
  body: (block)? @function.inside) @function.around

(static_method_declaration
  body: (block)? @function.inside) @function.around

(function_literal
  body: (block)? @function.inside) @function.around

[
  (enum_declaration)
  (interface_declaration)
  (struct_declaration)
] @class.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(struct_field_declaration) @entry.inside @entry.around

(enum_field_definition) @entry.inside @entry.around

(keyed_element
  value: (_) @entry.inside) @entry.around

(map_keyed_element
  value: (_) @entry.inside) @entry.around

(array_creation
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
