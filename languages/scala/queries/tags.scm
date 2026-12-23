; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(class_definition
  name: (_) @name) @definition.class

(enum_definition
  name: (_) @name) @definition.enum

(object_definition
  name: (_) @name) @definition.module

(package_object
  name: (_) @name) @definition.module

(trait_definition
  name: (_) @name) @definition.interface

(function_definition
  name: (_) @name) @definition.function

(function_declaration
  name: (_) @name) @definition.function

(type_definition
  name: (_) @name) @definition.type

(given_definition
  name: (_) @name) @definition.constant

(full_enum_case
  name: (_) @name) @definition.constant

(simple_enum_case
  name: (_) @name) @definition.constant

(val_definition
  pattern: (_) @name) @definition.constant

(var_definition
  pattern: (_) @name) @definition.constant
