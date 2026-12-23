(component_definition
  name: (user_type_identifier) @name) @definition.class

(global_definition
  name: (user_type_identifier) @name) @definition.module

(struct_definition
  name: (user_type_identifier) @name) @definition.struct

(enum_definition
  name: (user_type_identifier) @name) @definition.enum

(interface_definition
  name: (user_type_identifier) @name) @definition.interface

(function_definition
  name: (simple_identifier) @name) @definition.function

(callback
  name: (simple_identifier) @name) @definition.function

(property
  name: (simple_identifier) @name) @definition.field
