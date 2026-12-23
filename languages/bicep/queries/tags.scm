(module_declaration
  .
  (identifier) @name) @definition.module

(user_defined_function
  name: (identifier) @name) @definition.function

(type_declaration
  .
  (identifier) @name) @definition.type

(resource_declaration
  .
  (identifier) @name) @definition.struct

[
  (parameter_declaration
    .
    (identifier) @name)
  (variable_declaration
    .
    (identifier) @name)
] @definition.variable
