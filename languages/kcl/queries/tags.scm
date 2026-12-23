(schema_statement
  name: (_) @name) @definition.class

(protocol_statement
  name: (_) @name) @definition.interface

(mixin_statement
  name: (_) @name) @definition.class

(rule_statement
  name: (_) @name) @definition.function

(type_alias
  name: (_) @name) @definition.type

(module
  (attribute
    name: (_) @name
    value: (lambda)) @definition.function)

(module
  (attribute
    name: (_) @name) @definition.constant)
