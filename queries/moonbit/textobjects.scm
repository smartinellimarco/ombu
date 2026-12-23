; From Helix (MPL-2.0).

[
  (function_definition
    (block_expression
      "{"
      .
      (_)* @function.inside
      "}"))
  (impl_definition
    (block_expression
      "{"
      .
      (_)* @function.inside
      "}"))
  (function_definition
    (external_source) @function.inside)
  (trait_method_declaration)
] @function.around

(test_definition
  (block_expression
    "{"
    .
    (_)* @test.inside
    "}")) @test.around

[
  (enum_definition
    "{"
    .
    (_)* @class.inside
    "}")
  (struct_definition
    "{"
    .
    (_)* @class.inside
    "}")
  (trait_definition
    "{"
    .
    (_)* @class.inside
    "}")
] @class.around

(dot_apply_expression
  (argument) @parameter.inside @parameter.around
  .
  ","? @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(map_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around

(block_comment) @comment.inside @comment.around
