(ui_inline_component
  name: (identifier) @name) @definition.class

; An object by its id
((ui_object_definition
  initializer: (ui_object_initializer
    (ui_binding
      name: (identifier) @_name
      value: (expression_statement
        (identifier) @name)))) @definition.class
  (#eq? @_name "id"))

(enum_declaration
  name: (identifier) @name) @definition.enum

(function_declaration
  name: (identifier) @name) @definition.function

(ui_signal
  name: (identifier) @name) @definition.function

(ui_property
  name: (identifier) @name) @definition.field
