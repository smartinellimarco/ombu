; From Helix (MPL-2.0).

(class_declaration
  body: (_)? @class.inside) @class.around

(protocol_declaration
  body: (_)? @class.inside) @class.around

(function_declaration
  body: (_)? @function.inside) @function.around

(init_declaration
  body: (_)? @function.inside) @function.around

(deinit_declaration
  body: (_)? @function.inside) @function.around

(subscript_declaration
  (computed_property) @function.inside) @function.around

(computed_getter
  (statements)? @function.inside) @function.around

(computed_setter
  (statements)? @function.inside) @function.around

(lambda_literal
  (statements)? @function.inside) @function.around

(parameter) @parameter.inside @parameter.around

(lambda_parameter) @parameter.inside @parameter.around

(value_arguments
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

(array_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(dictionary_literal
  value: (_) @entry.inside @entry.around)

(enum_entry) @entry.inside @entry.around

; XCTest's `func testA()`
((function_declaration
  name: (simple_identifier) @_name
  body: (_)? @test.inside) @test.around
  (#match? @_name "^test"))

((function_declaration
  (modifiers
    (attribute
      (user_type
        (type_identifier) @_attribute)))
  body: (_)? @test.inside) @test.around
  (#eq? @_attribute "Test"))

(comment) @comment.inside

(comment)+ @comment.around

(multiline_comment) @comment.inside @comment.around
