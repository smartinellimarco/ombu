(definition
  value: (_) @function.inside) @function.around

(abstraction
  body: (_) @function.inside) @function.around

(reduction
  ":"
  _* @test.inside) @test.around

(parameters
  (identifier) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
