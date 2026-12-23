(class_decl
  name: (_) @name) @definition.class

(module_decl
  name: (_) @name) @definition.module

(interface_decl
  name: (_) @name) @definition.interface

(type_alias_decl
  .
  "type"
  .
  (alias_name) @name) @definition.type

(const_decl
  (const_name) @name) @definition.constant

(global_decl
  (global_name) @name) @definition.variable

(method_member
  name: (method_name) @name) @definition.method

(alias_member
  name: (method_name) @name) @definition.method

(attribute_member
  name: (method_name) @name) @definition.property
