; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(class_declaration
  name: (_) @name) @definition.class

(enum_declaration
  name: (_) @name) @definition.class

(trait_declaration
  name: (_) @name) @definition.class

(interface_declaration
  name: (_) @name) @definition.interface

(function_definition
  name: (_) @name) @definition.function

(method_declaration
  name: (_) @name) @definition.method

(namespace_definition
  name: (_) @name) @definition.module

(const_element
  .
  (name) @name) @definition.constant
