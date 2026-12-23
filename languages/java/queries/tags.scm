; From Helix (MPL-2.0).

(class_declaration
  name: (_) @name) @definition.class

(record_declaration
  name: (_) @name) @definition.class

(enum_declaration
  name: (_) @name) @definition.enum

(interface_declaration
  name: (_) @name) @definition.interface

(annotation_type_declaration
  name: (_) @name) @definition.interface

(method_declaration
  name: (_) @name) @definition.method

(constructor_declaration
  name: (_) @name) @definition.method

(compact_constructor_declaration
  name: (_) @name) @definition.method

(module_declaration
  name: (_) @name) @definition.module

(field_declaration
  declarator: (variable_declarator
    name: (_) @name)) @definition.field

(enum_constant
  name: (_) @name) @definition.constant
