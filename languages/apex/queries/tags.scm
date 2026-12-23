(class_declaration
  name: (_) @name) @definition.class

(enum_declaration
  name: (_) @name) @definition.enum

(interface_declaration
  name: (_) @name) @definition.interface

(method_declaration
  name: (_) @name) @definition.method

(constructor_declaration
  name: (_) @name) @definition.method

(trigger_declaration
  name: (_) @name) @definition.function

(field_declaration
  declarator: (variable_declarator
    name: (_) @name)) @definition.field

(enum_constant
  name: (_) @name) @definition.constant
