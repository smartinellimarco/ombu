; From Helix (MPL-2.0).

(function_definition
  (function_identifier
    .
    (lowercase_identifier) @name)) @definition.function

(function_definition
  (function_identifier
    (type_name)
    (lowercase_identifier) @name)) @definition.method

[
  (impl_definition
    (function_identifier
      (lowercase_identifier) @name))
  (trait_method_declaration
    (function_identifier
      (lowercase_identifier) @name))
] @definition.method

[
  (struct_definition
    (identifier) @name)
  (tuple_struct_definition
    (identifier) @name)
] @definition.struct

(enum_definition
  (identifier) @name) @definition.enum

[
  (error_type_definition
    (identifier) @name)
  (type_definition
    (identifier) @name)
] @definition.type

(trait_definition
  (identifier) @name) @definition.interface

(const_definition
  (uppercase_identifier) @name) @definition.constant

(value_definition
  (lowercase_identifier) @name) @definition.constant
