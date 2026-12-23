(function_or_value_defn
  (function_declaration_left
    .
    (identifier) @name)) @definition.function

(member_defn
  (method_or_prop_defn
    name: (property_or_ident
      (identifier) @name
      .))) @definition.method

(type_definition
  (_
    (type_name
      type_name: (identifier) @name))) @definition.type

(union_type_case
  (identifier) @name) @definition.constant

(module_defn
  (identifier) @name) @definition.module

(named_module
  name: (_) @name) @definition.module

(namespace
  name: (_) @name) @definition.module
