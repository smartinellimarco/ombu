(function
  name: (variable) @name) @definition.function

(foreign_import
  name: (variable) @name) @definition.function

(data
  name: (type) @name) @definition.type

(newtype
  name: (type) @name) @definition.type

(type_alias
  name: (type) @name) @definition.type

(class_declaration
  (class_head
    (class_name
      (type) @name))) @definition.interface

(purescript
  name: (qualified_module) @name) @definition.module
