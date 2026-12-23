; From Helix (MPL-2.0).

((method_definition
  name: (_) @name) @definition.method
  (#not-eq? @name "constructor"))

(class_declaration
  name: (_) @name) @definition.class

[
  (function_declaration
    name: (_) @name)
  (generator_function_declaration
    name: (_) @name)
] @definition.function

(variable_declarator
  name: (identifier) @name
  value: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ]) @definition.function

(variable_declarator
  name: (identifier) @name
  value: (class)) @definition.class

(assignment_expression
  left: [
    (identifier) @name
    (member_expression
      property: (property_identifier) @name)
  ]
  right: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ]) @definition.function

(pair
  key: (property_identifier) @name
  value: [
    (arrow_function)
    (function_expression)
    (generator_function)
  ]) @definition.function

; The constants of the module

((program
  [
    (lexical_declaration
      kind: "const"
      (variable_declarator
        name: (identifier) @name
        value: (_) @_value) @definition.constant)
    (export_statement
      declaration: (lexical_declaration
        kind: "const"
        (variable_declarator
          name: (identifier) @name
          value: (_) @_value) @definition.constant))
  ])
  (#not-kind-eq? @_value "arrow_function" "class" "function_expression" "generator_function"))
