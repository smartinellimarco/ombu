; inherits: c
; From Helix (MPL-2.0).

(function_declarator
  declarator: (qualified_identifier name: (identifier) @name)) @definition.function

(class_specifier
  name: (type_identifier) @name
  body: (field_declaration_list)) @definition.class

(namespace_definition
  name: (namespace_identifier) @name) @definition.module

(concept_definition
  name: (identifier) @name) @definition.interface

(alias_declaration
  name: (type_identifier) @name) @definition.type

(function_declarator
  declarator: [
    (destructor_name)
    (operator_name)
  ] @name) @definition.function

(interface_specifier
  name: (_) @name) @definition.interface
