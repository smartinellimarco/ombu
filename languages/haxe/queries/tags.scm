; From Helix (MPL-2.0).

(class_declaration
  name: (identifier) @name) @definition.class

(interface_declaration
  name: (identifier) @name) @definition.interface

(enum_declaration
  name: (identifier) @name) @definition.enum

(enum_abstract_declaration
  name: (identifier) @name) @definition.enum

(typedef_declaration
  name: (identifier) @name) @definition.type

(module
  (function_declaration
    name: (identifier) @name) @definition.function)

(block
  (function_declaration
    name: (identifier) @name) @definition.method)

(function_declaration
  name: "new" @name) @definition.constructor

(class_declaration
  body: (block
    (variable_declaration
      name: (identifier) @name) @definition.field))
