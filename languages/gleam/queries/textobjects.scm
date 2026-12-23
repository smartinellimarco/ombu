; From Helix (MPL-2.0).

(function
  body: (_)? @function.inside) @function.around

(anonymous_function
  body: (_)? @function.inside) @function.around

((function
  name: (identifier) @_name
  body: (block) @test.inside) @test.around
  (#match? @_name "_test$"))

(type_definition
  (data_constructors)? @class.inside) @class.around

(function_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(data_constructor_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(case_clause
  value: (_) @entry.inside) @entry.around

(data_constructor) @entry.inside @entry.around

[
  (comment)
  (module_comment)
  (statement_comment)
] @comment.inside

(comment)+ @comment.around

(statement_comment)+ @comment.around

(module_comment)+ @comment.around
