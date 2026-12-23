(method_declaration
  body: (_)? @function.inside) @function.around

(constructor_declaration
  body: (_)? @function.inside) @function.around

(closure) @function.inside @function.around

(lambda_expression
  body: (_)? @function.inside) @function.around

(class_declaration
  body: (_)? @class.inside) @class.around

(interface_declaration
  body: (_)? @class.inside) @class.around

(trait_declaration
  body: (_)? @class.inside) @class.around

(record_declaration
  body: (_)? @class.inside) @class.around

(enum_declaration
  body: (_)? @class.inside) @class.around

(annotation_declaration
  body: (_)? @class.inside) @class.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(array_initializer
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enum_body
  ((enum_constant) @entry.inside
    .
    ","? @entry.around) @entry.around)

(map
  ((entry
    value: (_) @entry.inside) @entry.around
    .
    ","? @entry.around))

; A feature of Spock is named by a string, and a test of JUnit has its annotation
(method_declaration
  name: (string)
  body: (_)? @test.inside) @test.around

((method_declaration
  (annotation
    name: (qualified_name) @_annotation)
  body: (_)? @test.inside) @test.around
  (#any-of? @_annotation "ParameterizedTest" "RepeatedTest" "Test" "TestFactory"))

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
