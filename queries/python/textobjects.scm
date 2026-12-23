; From Helix (MPL-2.0).

((function_definition
  body: (block)? @function.inside) @function.around
  (#not-has-parent? @function.around "decorated_definition"))

(decorated_definition
  definition: (function_definition
    body: (block)? @function.inside)) @function.around

(lambda
  body: (_) @function.inside) @function.around

((class_definition
  body: (block)? @class.inside) @class.around
  (#not-has-parent? @class.around "decorated_definition"))

(decorated_definition
  definition: (class_definition
    body: (block)? @class.inside)) @class.around

(parameters
  ((_) @parameter.inside . ","? @parameter.around) @parameter.around)

(lambda_parameters
  ((_) @parameter.inside . ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside . ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around

((function_definition
   name: (identifier) @_name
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
