(model_statement
  name: (_) @name) @definition.struct

(enum_statement
  name: (_) @name) @definition.enum

(interface_statement
  name: (_) @name) @definition.interface

[
  (alias_statement
    name: (_) @name)
  (scalar_statement
    name: (_) @name)
  (union_statement
    name: (_) @name)
] @definition.type

(namespace_statement
  name: (_) @name) @definition.module

[
  (function_declaration_statement
    name: (_) @name)
  (operation_statement
    name: (_) @name)
] @definition.function

(interface_member
  name: (_) @name) @definition.method

(const_statement
  name: (_) @name) @definition.constant
