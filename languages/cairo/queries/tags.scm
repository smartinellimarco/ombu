; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(struct_item
  name: (type_identifier) @name) @definition.struct

(const_item
  name: (identifier) @name) @definition.constant

(trait_item
  name: (type_identifier) @name) @definition.interface

(enum_item
  name: (type_identifier) @name) @definition.enum

(type_item
  name: (type_identifier) @name) @definition.type

(mod_item
  name: (identifier) @name) @definition.module

(function_item
  (function
    name: (identifier) @name)) @definition.function

(function_signature_item
  (function
    name: (identifier) @name)) @definition.function

(external_function_item
  (function
    name: (identifier) @name)) @definition.function

(impl_item
  .
  (identifier) @name) @definition.class

(declaration_list
  (function_item
    (function
      name: (identifier) @name)) @definition.method)

(macro_definition
  name: (identifier) @name) @definition.macro
