; Functions and components, with the `export` before them

([
  (component_declaration
    body: (_) @function.inside)
  (fragment_declaration
    body: (_) @function.inside)
  (function_declaration
    body: (_) @function.inside)
] @function.around
  (#not-has-parent? @function.around "export_statement"))

(export_statement
  [
    (component_declaration
      body: (_) @function.inside)
    (fragment_declaration
      body: (_) @function.inside)
    (function_declaration
      body: (_) @function.inside)
  ]) @function.around

[
  (arrow_function
    body: (_) @function.inside)
  (function_expression
    body: (_) @function.inside)
  (method_definition
    body: (_) @function.inside)
] @function.around

([
  (class_declaration
    body: (_) @class.inside)
  (enum_declaration
    body: (_) @class.inside)
  (interface_declaration
    body: (_) @class.inside)
  (type_alias_declaration
    value: (_) @class.inside)
] @class.around
  (#not-has-parent? @class.around "export_statement"))

(export_statement
  [
    (class_declaration
      body: (_) @class.inside)
    (enum_declaration
      body: (_) @class.inside)
    (interface_declaration
      body: (_) @class.inside)
    (type_alias_declaration
      value: (_) @class.inside)
  ]) @class.around

(class_expression
  body: (_) @class.inside) @class.around

(jsx_self_closing_element) @xml-element.inside @xml-element.around

(jsx_element
  open_tag: (_)
  (_)* @xml-element.inside
  close_tag: (_)) @xml-element.around

(jsx_fragment
  open_tag: (_)
  (_)* @xml-element.inside
  close_tag: (_)) @xml-element.around

(style_element
  (raw_text)? @xml-element.inside) @xml-element.around

(script_element
  (raw_text)? @xml-element.inside) @xml-element.around

; Parameters

(formal_parameters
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

(arrow_function
  parameter: (_) @parameter.inside @parameter.around)

; Entries

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple_type
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(pair
  value: (_) @entry.inside) @entry.around

(pair_pattern
  value: (_) @entry.inside) @entry.around

(object
  (shorthand_property_identifier) @entry.inside @entry.around)

(object_pattern
  (shorthand_property_identifier_pattern) @entry.inside @entry.around)

(property_signature
  (type) @entry.inside) @entry.around

(enum_body
  name: (_) @entry.inside @entry.around)

(enum_assignment
  (initializer
    (_) @entry.inside)) @entry.around

(jsx_attribute
  value: (_) @entry.inside) @entry.around

; it("does", () => {})
((call_expression
  function: [
    (identifier) @_name
    (member_expression
      object: (identifier) @_name)
  ]
  arguments: (arguments
    [
      (arrow_function
        body: (_) @test.inside)
      (function_expression
        body: (_) @test.inside)
    ])) @test.around
  (#any-of? @_name "it" "test"))

(comment) @comment.inside

(comment)+ @comment.around
