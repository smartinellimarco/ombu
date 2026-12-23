; From Helix (MPL-2.0).

((python_function_definition
  body: (block)? @function.inside) @function.around
  (#not-has-parent? @function.around "decorated_definition"))

(lambda
  body: (_) @function.inside) @function.around

(parameters
  ((_) @parameter.inside . ","? @parameter.around) @parameter.around)

(lambda_parameters
  ((_) @parameter.inside . ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside . ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around

((python_function_definition
   name: (python_identifier) @_name
   body: (block)? @test.inside) @test.around
 (#match? @_name "^test_"))

(list
  (_) @entry.around)

(tuple
  (_) @entry.around)

(set
  (_) @entry.around)

(pair
  value: (_) @entry.inside) @entry.around

(function_definition
  (shell_content)+ @function.inside) @function.around

(anonymous_python_function
  (block) @function.inside) @function.around

(variable_assignment
  (literal) @entry.inside) @entry.around
