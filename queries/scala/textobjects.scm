; From Helix (MPL-2.0).

(function_definition
  body: (_)? @function.inside) @function.around

(class_definition
  body: (_)? @class.inside) @class.around

(object_definition
  body: (_)? @class.inside) @class.around

(package_object
  body: (_)? @class.inside) @class.around

(trait_definition
  body: (_)? @class.inside) @class.around

(enum_definition
  body: (_)? @class.inside) @class.around

(lambda_expression
  [
    "=>"
    "?=>"
  ]
  .
  (_) @function.inside) @function.around

(given_definition
  body: (_)? @class.inside) @class.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(class_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_types
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(bindings
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(case_clause
  body: (_) @entry.inside) @entry.around

[
  (full_enum_case)
  (simple_enum_case)
] @entry.inside @entry.around

; ScalaTest, munit and specs2
((call_expression
  function: (call_expression
    function: (identifier) @_test)
  arguments: (block) @test.inside) @test.around
  (#any-of? @_test "describe" "it" "test"))

(comment) @comment.inside

(comment)+ @comment.around

(block_comment) @comment.inside @comment.around
