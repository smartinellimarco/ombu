; From Helix (MPL-2.0).

; Functions, with the `export` before them

((function_declaration
  body: (_) @function.inside) @function.around
  (#not-has-parent? @function.around "export_statement"))

(export_statement
  declaration: (function_declaration
    body: (_) @function.inside)) @function.around

((generator_function_declaration
  body: (_) @function.inside) @function.around
  (#not-has-parent? @function.around "export_statement"))

(export_statement
  declaration: (generator_function_declaration
    body: (_) @function.inside)) @function.around

[
  (arrow_function
    body: (_) @function.inside)
  (function_expression
    body: (_) @function.inside)
  (generator_function
    body: (_) @function.inside)
  (method_definition
    body: (_) @function.inside)
] @function.around

((class_declaration
  body: (_) @class.inside) @class.around
  (#not-has-parent? @class.around "export_statement"))

(export_statement
  declaration: (class_declaration
    body: (_) @class.inside)) @class.around

(class
  body: (_) @class.inside) @class.around

; Parameters

(formal_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(arrow_function
  parameter: (_) @parameter.inside @parameter.around)

; Entries

(array
  (_) @entry.inside @entry.around)

(pair
  value: (_) @entry.inside) @entry.around

(pair_pattern
  value: (_) @entry.inside) @entry.around

[
  (shorthand_property_identifier)
  (shorthand_property_identifier_pattern)
] @entry.inside @entry.around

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
