; From Helix (MPL-2.0).

(function_declaration
  body: (_)? @function.inside) @function.around

(test_declaration
  (block) @test.inside) @test.around

(variable_declaration
  (struct_declaration) @class.inside) @class.around

(variable_declaration
  (enum_declaration) @class.inside) @class.around

(variable_declaration
  (union_declaration) @class.inside) @class.around

(variable_declaration
  (opaque_declaration) @class.inside) @class.around

(variable_declaration
  (error_set_declaration) @class.inside) @class.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(initializer_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(container_field) @entry.inside @entry.around

(switch_case) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
