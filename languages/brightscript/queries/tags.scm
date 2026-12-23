((function_declaration
  name: (identifier) @name) @definition.function
  (#not-has-parent? @definition.function "class_body"))

(class_body
  (function_declaration
    name: (identifier) @name) @definition.method)

(class_body
  (field
    name: (identifier) @name) @definition.field)

(class_declaration
  name: (identifier) @name) @definition.class

(interface_declaration
  name: (identifier) @name) @definition.interface

(enum_declaration
  name: (identifier) @name) @definition.enum

(namespace_declaration
  name: (_) @name) @definition.module

(const_declaration
  name: (identifier) @name) @definition.constant

(compile_constant
  name: (identifier) @name) @definition.constant

(type_declaration
  name: (identifier) @name) @definition.type
