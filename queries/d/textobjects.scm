; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(function_declaration
  (function_body)? @function.inside) @function.around

(function_literal
  (block_statement) @function.inside) @function.around

(constructor
  (function_body)? @function.inside) @function.around

(destructor
  (function_body)? @function.inside) @function.around

(class_declaration
  (aggregate_body)? @class.inside) @class.around

(interface_declaration
  (aggregate_body)? @class.inside) @class.around

(struct_declaration
  (aggregate_body)? @class.inside) @class.around

(union_declaration
  (aggregate_body)? @class.inside) @class.around

(enum_declaration) @class.around

(template_declaration) @class.around

(unittest_declaration
  (block_statement) @test.inside) @test.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(template_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(named_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(template_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enum_member) @entry.inside @entry.around

(member_initializer) @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
