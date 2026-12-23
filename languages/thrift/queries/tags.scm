[
  (exception_definition
    "exception"
    .
    (identifier) @name)
  (struct_definition
    "struct"
    .
    (identifier) @name)
] @definition.struct

(union_definition
  "union"
  .
  (identifier) @name) @definition.union

(enum_definition
  type: (identifier) @name) @definition.enum

(service_definition
  "service"
  .
  (identifier) @name) @definition.interface

(function_definition
  (identifier) @name) @definition.method

(const_definition
  (identifier) @name) @definition.constant

(typedef_definition
  (typedef_identifier) @name) @definition.type
