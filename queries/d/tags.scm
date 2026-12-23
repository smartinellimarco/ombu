(function_declaration
  (identifier) @name) @definition.function

(aggregate_body
  (function_declaration
    (identifier) @name) @definition.method)

(constructor
  (this) @name) @definition.method

(class_declaration
  (identifier) @name) @definition.class

(interface_declaration
  (identifier) @name) @definition.interface

(struct_declaration
  (identifier) @name) @definition.struct

(union_declaration
  (identifier) @name) @definition.struct

(enum_declaration
  (identifier) @name) @definition.enum

(template_declaration
  (identifier) @name) @definition.class

(alias_declaration
  (alias_initializer
    .
    (identifier) @name)) @definition.type

(manifest_constant
  (manifest_declarator
    .
    (identifier) @name)) @definition.constant

(module_declaration
  (module_fqn) @name) @definition.module
