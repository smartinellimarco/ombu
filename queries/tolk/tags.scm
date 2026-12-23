[
  (function_declaration
    name: (_) @name)
  (get_method_declaration
    name: (_) @name)
] @definition.function

(method_declaration
  name: (_) @name) @definition.method

(struct_declaration
  name: (_) @name) @definition.struct

(enum_declaration
  name: (_) @name) @definition.enum

(type_alias_declaration
  name: (_) @name) @definition.type

(constant_declaration
  name: (_) @name) @definition.constant
