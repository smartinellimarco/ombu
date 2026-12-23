(class_definition
  .
  "class"
  .
  (_) @name) @definition.class

(node_definition
  (node_name) @name) @definition.class

(defined_resource_type
  "define"
  .
  (_) @name) @definition.function

(function_declaration
  "function"
  .
  (_) @name) @definition.function

(type_declaration
  "type"
  .
  (_) @name) @definition.type
