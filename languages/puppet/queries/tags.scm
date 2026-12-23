(class_definition
  name: (_) @name) @definition.class

(node_definition
  (node_name) @name) @definition.class

[
  (defined_resource_type
    name: (_) @name)
  (function_declaration
    name: (_) @name)
] @definition.function

(type_declaration
  name: (_) @name) @definition.type
