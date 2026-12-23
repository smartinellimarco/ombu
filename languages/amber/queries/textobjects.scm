; From Helix (MPL-2.0).

(function_definition
  body: (_) @function.inside) @function.around

(main_block
  body: (_) @function.inside) @function.around

(test_block
  body: (_) @test.inside) @test.around

(function_parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around

(doc_comment) @comment.inside @comment.around
