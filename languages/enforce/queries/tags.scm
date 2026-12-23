(decl_class
  typename: (identifier) @name) @definition.class

(decl_enum
  typename: (identifier) @name) @definition.enum

(typedef
  alias: (identifier) @name) @definition.type

(compilation_unit
  (decl_method
    name: (identifier) @name) @definition.function)

(class_body
  (decl_method
    name: (identifier) @name) @definition.method)

(class_body
  (decl_field
    name: (identifier) @name) @definition.field)

(enum_member
  name: (identifier) @name) @definition.constant
