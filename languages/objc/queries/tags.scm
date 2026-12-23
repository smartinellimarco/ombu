; inherits: c

(class_interface
  .
  "@interface"
  .
  (identifier) @name) @definition.class

(class_implementation
  .
  "@implementation"
  .
  (identifier) @name) @definition.class

(protocol_declaration
  .
  "@protocol"
  .
  (identifier) @name) @definition.interface

(method_definition
  .
  (method_type)?
  .
  (identifier) @name) @definition.method

(property_declaration
  (struct_declaration
    (struct_declarator
      [
        (identifier) @name
        (pointer_declarator
          (identifier) @name)
      ]))) @definition.field
