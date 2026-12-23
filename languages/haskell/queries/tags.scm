(function
  name: (variable) @name) @definition.function

(declarations
  (bind
    name: (variable) @name) @definition.constant)

(class
  (class_declarations
    (signature
      name: (variable) @name) @definition.method))

(data_type
  name: (name) @name) @definition.type

(newtype
  name: (name) @name) @definition.type

(type_synonym
  name: (name) @name) @definition.type

(class
  name: (name) @name) @definition.interface

(data_constructor
  (_
    name: (constructor) @name)) @definition.constant

(header
  module: (module) @name) @definition.module
