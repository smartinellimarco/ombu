[
  (extern_unit_declaration
    (identifier) @name)
  (unit_definition
    (identifier) @name)
] @definition.function

(struct_definition
  (identifier) @name) @definition.struct

(enum_definition
  (identifier) @name) @definition.enum

(trait
  (identifier) @name) @definition.interface

(mod
  (identifier) @name) @definition.module
