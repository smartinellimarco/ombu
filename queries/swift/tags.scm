; From Helix (MPL-2.0).

(class_declaration
  declaration_kind: "class"
  name: (_) @name) @definition.class

(class_declaration
  declaration_kind: "actor"
  name: (_) @name) @definition.class

(class_declaration
  declaration_kind: "extension"
  name: (_) @name) @definition.class

(class_declaration
  declaration_kind: "struct"
  name: (_) @name) @definition.struct

(class_declaration
  declaration_kind: "enum"
  name: (_) @name) @definition.enum

(protocol_declaration
  name: (_) @name) @definition.interface

(typealias_declaration
  name: (_) @name) @definition.type

(function_declaration
  name: (simple_identifier) @name) @definition.function

(protocol_function_declaration
  name: (simple_identifier) @name) @definition.function

(init_declaration
  "init" @name) @definition.function

(property_declaration
  name: (pattern
    bound_identifier: (simple_identifier) @name)) @definition.constant

(enum_entry
  name: (simple_identifier) @name) @definition.constant
