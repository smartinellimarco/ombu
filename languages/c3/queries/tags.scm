(func_definition
  (func_header
    name: (_) @name)) @definition.function

(func_declaration
  (func_header
    name: (_) @name)) @definition.function

(func_definition
  (func_header
    method_type: (_)
    name: (_) @name)) @definition.method

(macro_declaration
  (macro_header
    name: (_) @name)) @definition.macro

(struct_declaration
  name: (type_ident) @name) @definition.struct

(bitstruct_declaration
  name: (type_ident) @name) @definition.struct

(enum_declaration
  name: (type_ident) @name) @definition.enum

(interface_declaration
  name: (type_ident) @name) @definition.interface

(alias_declaration
  name: (_) @name) @definition.type

(typedef_declaration
  name: (type_ident) @name) @definition.type

(const_declaration
  name: (const_ident) @name) @definition.constant

(module_declaration
  path: (path_ident) @name) @definition.module
