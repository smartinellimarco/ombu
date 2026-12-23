; From Helix (MPL-2.0).

(class_declaration
  (type_identifier) @name) @definition.class

(object_declaration
  (type_identifier) @name) @definition.class

(function_declaration
  (simple_identifier) @name) @definition.function

(class_body
  (function_declaration
    (simple_identifier) @name) @definition.method)

(property_declaration
  (variable_declaration
    (simple_identifier) @name)) @definition.constant

(type_alias
  "typealias"
  .
  (type_identifier) @name) @definition.type

(enum_entry
  (simple_identifier) @name) @definition.constant
