; inherits: _vim

(function_definition
  name: (_) @name) @definition.function

(function_signature
  name: (_) @name) @definition.method

(class_definition
  name: (identifier) @name) @definition.class

(interface_definition
  name: (identifier) @name) @definition.interface

(enum_definition
  name: (identifier) @name) @definition.enum

(type_definition
  name: (identifier) @name) @definition.type
