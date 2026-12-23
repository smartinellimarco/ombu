; From Helix (MPL-2.0).

(function_declaration
  name: (identifier) @name) @definition.function

(struct_declaration
  name: (identifier) @name) @definition.struct

(type_alias_declaration
  (identifier) @name) @definition.type

(global_variable_declaration
  (variable_declaration
    (variable_identifier_declaration
      name: (identifier) @name))) @definition.variable

(global_constant_declaration
  (variable_identifier_declaration
    name: (identifier) @name)) @definition.constant
