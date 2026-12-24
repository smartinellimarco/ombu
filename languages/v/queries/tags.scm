(function_declaration
  !receiver
  !type
  name: [
    (foreign_name)
    (identifier)
  ] @name) @definition.function

(function_declaration
  receiver: (_)
  name: (_) @name) @definition.method

(function_declaration
  type: (_)
  name: (_) @name) @definition.method

(method_declaration
  name: (field_identifier) @name) @definition.method

(struct_declaration
  name: (_) @name) @definition.struct

(enum_declaration
  name: (_) @name) @definition.enum

(interface_declaration
  name: (_) @name) @definition.interface

(type_declaration
  name: (_) @name) @definition.type

(const_definition
  name: (_) @name) @definition.constant

(global_var_definition
  name: (_) @name) @definition.variable
