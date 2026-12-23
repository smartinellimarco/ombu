[
  (list_statement
    .
    (identifier) @name)
  (map_statement
    .
    (identifier) @name)
  (simple_shape_statement
    (identifier) @name)
] @definition.type

[
  (structure_statement
    .
    (identifier) @name)
  (union_statement
    .
    (identifier) @name)
] @definition.struct

(enum_statement
  .
  (identifier) @name) @definition.enum

[
  (resource_statement
    .
    (identifier) @name)
  (service_statement
    .
    (identifier) @name)
] @definition.class

(operation_statement
  .
  (identifier) @name) @definition.function
