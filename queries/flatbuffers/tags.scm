(type_decl
  table_or_struct_name: (_) @name) @definition.struct

(enum_decl
  enum_name: (_) @name) @definition.enum

(union_decl
  union_name: (_) @name) @definition.type

(rpc_decl
  rpc_name: (_) @name) @definition.interface

(rpc_method
  rpc_method_name: (_) @name) @definition.method
