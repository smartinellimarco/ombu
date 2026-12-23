; inherits: typescript
; From Helix (MPL-2.0).

(ui_object_definition
  initializer: (_) @class.inside) @class.around

(ui_object_definition_binding
  initializer: (_) @class.inside) @class.around

(ui_inline_component
  component: (_) @class.inside) @class.around

((ui_binding
  name: (identifier) @_name
  value: (_) @function.inside) @function.around
  (#match? @_name "^on[A-Z]"))

(ui_binding
  value: (_) @entry.inside) @entry.around

(ui_property
  value: (_)? @entry.inside) @entry.around

((ui_object_definition
  type_name: (identifier) @_name
  initializer: (_) @test.inside) @test.around
  (#eq? @_name "TestCase"))

((function_declaration
  name: (identifier) @_name
  body: (_) @test.inside) @test.around
  (#match? @_name "^test_"))

(ui_signal_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(ui_object_array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)
