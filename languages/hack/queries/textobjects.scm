(function_declaration
  body: (_)? @function.inside) @function.around

(method_declaration
  body: (_)? @function.inside) @function.around

(lambda_expression
  body: (_) @function.inside) @function.around

(anonymous_function_expression
  body: (_) @function.inside) @function.around

(class_declaration
  body: (_) @class.inside) @class.around

(interface_declaration
  body: (_) @class.inside) @class.around

(trait_declaration
  body: (_) @class.inside) @class.around

[
  (abstract_enum_class_declaration)
  (enum_class_declaration)
  (enum_declaration)
] @class.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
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

(array
  "["
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around
  (#not-kind-eq? @entry.inside "element_initializer"))

(array
  ((element_initializer
    "=>"
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(collection
  "{"
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around
  (#not-kind-eq? @entry.inside "element_initializer"))

(collection
  ((element_initializer
    "=>"
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(shape
  ((field_initializer
    "=>"
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(shape_type_specifier
  ((field_specifier
    "=>"
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enumerator
  "="
  (_) @entry.inside) @entry.around

; HackTest's `testA()`
((method_declaration
  name: (identifier) @_name
  body: (_) @test.inside) @test.around
  (#match? @_name "^test[A-Z]"))

(xhp_expression
  (xhp_open)
  _* @xml-element.inside
  (xhp_close)) @xml-element.around

(xhp_expression
  (xhp_open_close)) @xml-element.around

(comment) @comment.inside

(comment)+ @comment.around
