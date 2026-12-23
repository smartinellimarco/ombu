[
  (class_declaration
    (unqualified_type
      (symbol) @name))
  (struct_declaration
    (unqualified_type
      (symbol) @name))
] @definition.class

(interface_declaration
  (unqualified_type
    (symbol) @name)) @definition.interface

[
  (enum_declaration
    (symbol) @name)
  (errordomain_declaration
    (symbol) @name)
] @definition.enum

(namespace_declaration
  (symbol) @name) @definition.module

[
  (creation_method_declaration
    (symbol) @name)
  (method_declaration
    (symbol) @name)
] @definition.method

(delegate_declaration
  (symbol) @name) @definition.type

(signal_declaration
  (symbol) @name) @definition.field

[
  (field_declaration
    (identifier) @name)
  (property_declaration
    (symbol) @name)
] @definition.field

(constant_declaration
  (identifier) @name) @definition.constant
