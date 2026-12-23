(rule_decl
  name: (_) @name) @definition.function

(query_decl
  name: (_) @name) @definition.function

(function_decl
  .
  (_)
  .
  (identifier) @name) @definition.function

(type_declaration
  name: (_) @name) @definition.class
