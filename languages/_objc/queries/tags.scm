(class_interface
  name: (identifier) @name) @definition.class

(class_implementation
  name: (identifier) @name) @definition.class

(protocol_declaration
  name: (identifier) @name) @definition.interface

(method_definition
  .
  (method_type)?
  .
  (identifier) @name) @definition.method

(property_declaration
  (field_declaration
    declarator: [
      (field_identifier) @name
      (pointer_declarator
        declarator: (field_identifier) @name)
    ])) @definition.field
