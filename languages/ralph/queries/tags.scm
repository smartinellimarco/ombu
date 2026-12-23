(contract_declaration
  name: (type_identifier) @name) @definition.class

(asset_script_declaration
  name: (type_identifier) @name) @definition.class

(script_declaration
  name: (type_identifier) @name) @definition.class

(interface_declaration
  name: (type_identifier) @name) @definition.interface

(struct_declaration
  name: (type_identifier) @name) @definition.struct

(enum_declaration
  name: (type_identifier) @name) @definition.enum

(constant_declaration
  name: (type_identifier) @name) @definition.constant

(mapping_declaration
  name: (identifier) @name) @definition.variable

(function_declaration
  name: (_) @name) @definition.function
