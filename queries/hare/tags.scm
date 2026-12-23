(function_declaration
  name: (_) @name) @definition.function

(type_declaration
  .
  (identifier) @name) @definition.type

(global_binding
  .
  (identifier) @name) @definition.constant
