(procedure_definition
  name: (_) @name) @definition.function

(type_declaration
  name: (_) @name
  type: [
    (class_type)
    (helper_type)
  ]) @definition.class

(type_declaration
  name: (_) @name
  type: (interface_type)) @definition.interface

(type_declaration
  name: (_) @name
  type: (record_type)) @definition.struct

(type_declaration
  name: (_) @name
  type: (enum_type)) @definition.enum

(const_declaration
  name: (identifier) @name) @definition.constant

(source_file
  (unit_declaration
    name: (_) @name)) @definition.module
