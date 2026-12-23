(function_decl
  (function_header
    name: (identifier) @name)) @definition.function

(struct_decl
  name: (_) @name) @definition.struct

(type_alias_decl
  name: (_) @name) @definition.type

(global_value_decl
  name: (_) @name) @definition.constant

(global_variable_decl
  (variable_decl
    name: (identifier) @name)) @definition.variable
