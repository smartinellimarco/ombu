(class_declaration
  name: (identifier) @name) @definition.class

(interface_declaration
  name: (identifier) @name) @definition.interface

(enum_declaration
  name: (identifier) @name) @definition.enum

(abstract_declaration
  name: (identifier) @name) @definition.type

(typedef_declaration
  name: (identifier) @name) @definition.type

(module
  (function_declaration
    name: (identifier) @name) @definition.function)

(class_body
  (function_declaration
    name: (identifier) @name) @definition.method)

(function_declaration
  name: "new" @name) @definition.constructor

(class_body
  (variable_declaration
    (variable
      name: (identifier) @name)) @definition.field)
