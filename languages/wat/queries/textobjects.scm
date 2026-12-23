(function
  (body) @function.inside) @function.around

(module
  (_)+ @class.inside) @class.around

(type_definition
  (_) @class.inside .) @class.around

[
  (parameters)
  (locals)
] @parameter.inside @parameter.around

(comment_line) @comment.inside

(comment_line)+ @comment.around

(comment_block) @comment.inside @comment.around

((command
  "("
  .
  _ @_assert) @test.around
  (#match? @_assert "^assert"))
