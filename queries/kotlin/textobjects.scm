; From Helix (MPL-2.0).

(function_declaration
  (function_body)? @function.inside) @function.around

(anonymous_function
  (function_body)? @function.inside) @function.around

(secondary_constructor
  (statements)? @function.inside) @function.around

(getter
  (function_body)? @function.inside) @function.around

(setter
  (function_body)? @function.inside) @function.around

(lambda_literal
  (statements)? @function.inside) @function.around

(class_declaration
  [
    (class_body)
    (enum_class_body)
  ]? @class.inside) @class.around

(object_declaration
  (class_body)? @class.inside) @class.around

(companion_object
  (class_body)? @class.inside) @class.around

(function_value_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(primary_constructor
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(value_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(lambda_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(collection_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enum_entry) @entry.inside @entry.around

(when_entry
  (control_structure_body) @entry.inside) @entry.around

((function_declaration
  (modifiers
    (annotation
      (user_type
        (type_identifier) @_annotation)))
  (function_body)? @test.inside) @test.around
  (#any-of? @_annotation "ParameterizedTest" "RepeatedTest" "Test"))

(line_comment) @comment.inside

(line_comment)+ @comment.around

(multiline_comment) @comment.inside @comment.around
