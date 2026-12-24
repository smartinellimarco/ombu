; inherits: java

(rule_declaration
  name: (_) @name) @definition.function

(query_declaration
  name: (_) @name) @definition.function

(function_declaration
  name: (_) @name) @definition.function

(type_declaration
  name: (_) @name) @definition.class

(type_field
  name: (_) @name) @definition.field
