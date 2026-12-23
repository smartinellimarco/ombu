(function_declaration
  !receiver
  name: (identifier) @name) @definition.function

(function_declaration
  receiver: (_)
  name: (identifier) @name) @definition.method

(static_method_declaration
  name: (identifier) @name) @definition.method

(struct_declaration
  name: (identifier) @name) @definition.struct

(enum_declaration
  name: (identifier) @name) @definition.enum

(interface_declaration
  name: (identifier) @name) @definition.interface

(type_declaration
  name: (identifier) @name) @definition.type

(const_definition
  name: (identifier) @name) @definition.constant
