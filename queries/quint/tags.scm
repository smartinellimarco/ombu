(module_definition
  .
  "module"
  (qualified_identifier) @name) @definition.module

(operator_definition
  name: (_) @name) @definition.function

(type_alias
  (qualified_identifier) @name) @definition.type

(constant_declaration
  (qualified_identifier) @name) @definition.constant
