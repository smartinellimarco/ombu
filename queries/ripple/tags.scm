; From Helix (MPL-2.0).

[
  (component_declaration
    name: (identifier) @name)
  (fragment_declaration
    name: (identifier) @name)
  (function_declaration
    name: (identifier) @name)
] @definition.function

(class_declaration
  name: (identifier) @name) @definition.class

(method_definition
  name: (property_name) @name) @definition.method
