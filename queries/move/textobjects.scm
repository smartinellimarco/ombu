(function_definition
  body: (_) @function.inside) @function.around

(macro_function_definition
  body: (_) @function.inside) @function.around

(native_function_definition) @function.around

(struct_definition
  struct_fields: (_)? @class.inside) @class.around

(enum_definition
  enum_variants: (_) @class.inside) @class.around

(module_definition
  module_body: (_) @class.inside) @class.around

(field_annotation
  type: (_) @entry.inside) @entry.around

(exp_field
  expr: (_)? @entry.inside) @entry.around

(vector_literal
  (_) @entry.around)

((annotation
  (annotation_item
    name: (identifier) @_name))
  .
  (function_definition
    body: (_) @test.inside) @test.around
  (#any-of? @_name "random_test" "test"))

(arg_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_parameters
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

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
