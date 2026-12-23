(class_definition
  name: (identifier) @name) @definition.class

(interface_definition
  name: (identifier) @name) @definition.interface

(struct_definition
  name: (identifier) @name) @definition.struct

(enum_definition
  enum_name: (identifier) @name) @definition.enum

(method_definition
  name: (identifier) @name) @definition.method

(initializer
  ctor_name: "new" @name) @definition.constructor

(class_field
  name: (identifier) @name) @definition.field

(struct_field
  name: (identifier) @name) @definition.field

((variable_definition_statement
  name: (identifier) @name
  value: (closure)) @definition.function
  (#has-parent? @definition.function "source"))

((variable_definition_statement
  name: (identifier) @name
  value: (_) @_value) @definition.variable
  (#has-parent? @definition.variable "source")
  (#not-kind-eq? @_value "closure"))

(test_statement
  name: (string) @name) @definition.function
