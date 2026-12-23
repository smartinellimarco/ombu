(class_declaration
  name: (_) @name) @definition.class

(trait_declaration
  name: (_) @name) @definition.class

(interface_declaration
  name: (_) @name) @definition.interface

(abstract_enum_class_declaration
  name: (_) @name) @definition.enum

(enum_class_declaration
  name: (_) @name) @definition.enum

(enum_declaration
  name: (_) @name) @definition.enum

(enumerator
  .
  (identifier) @name) @definition.constant

(alias_declaration
  (identifier) @name) @definition.type

(function_declaration
  name: (_) @name) @definition.function

(method_declaration
  name: (_) @name) @definition.method

(namespace_declaration
  name: (_) @name) @definition.module

(const_declarator
  name: (_) @name) @definition.constant

(property_declarator
  name: (_) @name) @definition.field
