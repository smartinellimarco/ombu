(function_declaration
  body: (block)? @function.inside) @function.around

(constructor_declaration
  body: (block) @function.inside) @function.around

(struct_declaration
  body: (field_list) @class.inside) @class.around

(record_declaration
  body: (field_list)? @class.inside) @class.around

(interface_declaration
  body: (interface_body) @class.inside) @class.around

(program_declaration
  body: (program_body) @class.inside) @class.around

(parameter_list
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(field_list
  ((field_declaration
    type: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(field_initializer_list
  ((field_initializer
    value: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

((function_declaration
  (annotation
    name: (identifier) @_name)
  body: (block) @test.inside) @test.around
  (#eq? @_name "test"))

[
  (block_comment)
  (line_comment)
] @comment.inside

(block_comment) @comment.around

(line_comment)+ @comment.around
