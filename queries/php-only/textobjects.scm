; From Helix (MPL-2.0).

(class_declaration
  body: (_)? @class.inside) @class.around

(interface_declaration
  body: (_)? @class.inside) @class.around

(trait_declaration
  body: (_)? @class.inside) @class.around

(enum_declaration
  body: (_)? @class.inside) @class.around

(anonymous_class
  body: (_)? @class.inside) @class.around

(function_definition
  body: (_)? @function.inside) @function.around

(method_declaration
  body: (_)? @function.inside) @function.around

(arrow_function
  body: (_)? @function.inside) @function.around

(anonymous_function
  body: (_)? @function.inside) @function.around

(property_hook
  body: (_)? @function.inside) @function.around

(formal_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(anonymous_function_use_clause
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_creation_expression
  ((array_element_initializer
    (_) @entry.inside
    .)
    .
    ","? @entry.around) @entry.around)

(enum_case) @entry.inside @entry.around

(match_conditional_expression
  return_expression: (_) @entry.inside) @entry.around

(match_default_expression
  return_expression: (_) @entry.inside) @entry.around

; PHPUnit's `function testA()`
((method_declaration
  name: (name) @_name
  body: (_)? @test.inside) @test.around
  (#match? @_name "^test"))

(comment) @comment.inside

(comment)+ @comment.around
