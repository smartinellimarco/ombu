; From Helix (MPL-2.0).

(method_declaration
  body: (_)? @function.inside) @function.around

(constructor_declaration
  body: (_)? @function.inside) @function.around

(compact_constructor_declaration
  body: (_)? @function.inside) @function.around

(lambda_expression
  body: (_)? @function.inside) @function.around

(class_declaration
  body: (_)? @class.inside) @class.around

(interface_declaration
  body: (_)? @class.inside) @class.around

(record_declaration
  body: (_)? @class.inside) @class.around

(enum_declaration
  body: (_)? @class.inside) @class.around

(annotation_type_declaration
  body: (_)? @class.inside) @class.around

(formal_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(inferred_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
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

(array_initializer
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(element_value_array_initializer
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enum_body
  ((enum_constant) @entry.inside
    .
    ","? @entry.around) @entry.around)

(annotation_argument_list
  ((element_value_pair
    value: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

; JUnit
((method_declaration
  (modifiers
    [
      (annotation
        name: (identifier) @_annotation)
      (marker_annotation
        name: (identifier) @_annotation)
    ])
  body: (_)? @test.inside) @test.around
  (#any-of? @_annotation "ParameterizedTest" "RepeatedTest" "Test" "TestFactory"))

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
