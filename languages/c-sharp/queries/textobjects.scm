; From Helix (MPL-2.0).

(class_declaration
  body: (_)? @class.inside) @class.around

(struct_declaration
  body: (_)? @class.inside) @class.around

(interface_declaration
  body: (_)? @class.inside) @class.around

(record_declaration
  body: (_)? @class.inside) @class.around

(enum_declaration
  body: (_)? @class.inside) @class.around

(extension_declaration
  (extension_body)? @class.inside) @class.around

(method_declaration
  body: (_)? @function.inside) @function.around

(constructor_declaration
  body: (_)? @function.inside) @function.around

(destructor_declaration
  body: (_)? @function.inside) @function.around

(operator_declaration
  body: (_)? @function.inside) @function.around

(conversion_operator_declaration
  body: (_)? @function.inside) @function.around

(local_function_statement
  body: (_)? @function.inside) @function.around

(accessor_declaration
  body: (_)? @function.inside) @function.around

(lambda_expression
  body: (_)? @function.inside) @function.around

(anonymous_method_expression
  (block)? @function.inside) @function.around

(property_declaration
  accessors: (_) @function.inside) @function.around

(property_declaration
  value: (_) @function.inside) @function.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(bracketed_parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(bracketed_argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(initializer_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(collection_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enum_member_declaration) @entry.inside @entry.around

(switch_expression_arm) @entry.inside @entry.around

; `[Test]`, `[Fact]` and `[Theory]`
((method_declaration
  (attribute_list
    (attribute
      name: (identifier) @_attribute))
  body: (_)? @test.inside) @test.around
  (#any-of? @_attribute "Fact" "Test" "TestCase" "TestMethod" "Theory"))

(comment) @comment.inside

(comment)+ @comment.around

(documentation_comment)+ @comment.around
