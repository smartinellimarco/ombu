; From Helix (MPL-2.0).

(function_definition
  body: (_) @function.inside) @function.around

(test_definition
  body: (_) @test.inside) @test.around

(command
  argument: (_) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around

(array
  (_) @entry.inside @entry.around)
