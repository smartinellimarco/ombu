[
  (component_declaration
    name: (_) @name)
  (fragment_declaration
    name: (_) @name)
  (function_declaration
    name: (_) @name)
  (function_signature
    name: (_) @name)
] @definition.function

(variable_declarator
  name: (identifier) @name
  (initializer
    [
      (arrow_function)
      (function_expression)
    ])) @definition.function

(assignment_expression
  left: [
    (identifier) @name
    (member_expression
      property: (identifier) @name)
  ]
  right: [
    (arrow_function)
    (function_expression)
  ]) @definition.function

(pair
  key: (property_name) @name
  value: [
    (arrow_function)
    (function_expression)
  ]) @definition.function

(class_declaration
  name: (_) @name) @definition.class

(variable_declarator
  name: (identifier) @name
  (initializer
    (class_expression))) @definition.class

((method_definition
  name: (_) @name) @definition.method
  (#not-eq? @name "constructor"))

[
  (abstract_method_signature
    name: (_) @name)
  (method_signature
    name: (_) @name)
] @definition.method

(field_definition
  property: (_) @name
  (initializer
    [
      (arrow_function)
      (function_expression)
    ])) @definition.method

(interface_declaration
  name: (_) @name) @definition.interface

(type_alias_declaration
  name: (_) @name) @definition.type

(enum_declaration
  name: (_) @name) @definition.enum

[
  (internal_module
    name: (_) @name)
  (module_declaration
    name: (_) @name)
] @definition.module

; The constants of the module

((program
  [
    (_
      "const"
      (variable_declarator
        name: (identifier) @name
        (initializer
          (_) @_value)) @definition.constant)
    (export_statement
      (_
        "const"
        (variable_declarator
          name: (identifier) @name
          (initializer
            (_) @_value)) @definition.constant))
  ])
  (#not-kind-eq? @_value "arrow_function" "class_expression" "function_expression"))
