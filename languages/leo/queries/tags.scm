(program_declaration
  name: (program_id) @name) @definition.module

(function_declaration
  name: (identifier) @name) @definition.function

(struct_declaration
  name: (identifier) @name) @definition.struct

(record_declaration
  name: (identifier) @name) @definition.struct

(interface_declaration
  name: (identifier) @name) @definition.interface

(mapping_declaration
  name: (identifier) @name) @definition.variable

(storage_declaration
  name: (identifier) @name) @definition.variable

((constant_declaration
  name: (identifier) @name) @definition.constant
  (#not-has-parent? @definition.constant block))
