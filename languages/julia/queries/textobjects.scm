; From Helix (MPL-2.0).

(function_definition
  (block)? @function.inside) @function.around

(macro_definition
  (block)? @function.inside) @function.around

(assignment
  .
  (call_expression)
  (operator)
  .
  (_) @function.inside) @function.around

(arrow_function_expression
  (_)
  (_) @function.inside) @function.around

(do_clause
  (block) @function.inside) @function.around

(struct_definition
  (block)? @class.inside) @class.around

[
  (abstract_definition)
  (primitive_definition)
] @class.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(curly_expression
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(vector_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

((macrocall_expression
  (macro_identifier
    (identifier) @_name)
  (macro_argument_list) @test.inside) @test.around
  (#match? @_name "^(inferred|test|test_broken|test_deprecated|test_logs|test_nowarn|test_skip|test_throws|test_warn|testset)$"
))

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
