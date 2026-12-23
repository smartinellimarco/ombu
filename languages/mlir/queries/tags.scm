(operation
  name: (operation_name) @_name
  (symbol) @name
  (#match? @_name "module$")) @definition.module

(operation
  name: (operation_name) @_name
  (symbol) @name
  (#match? @_name "(func|sequence)$")) @definition.function

(operation
  name: (operation_name) @_name
  (symbol) @name
  (#match? @_name "global$")) @definition.constant

(alias_definition
  name: (type_name) @name) @definition.type

(alias_definition
  name: (attribute_name) @name) @definition.constant
