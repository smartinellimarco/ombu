(package_decl
  (decl_head
    (id) @name
    .)) @definition.module

(interface_item
  name: (id) @name) @definition.interface

(world_item
  name: (id) @name) @definition.module

(record_item
  name: (id) @name) @definition.struct

(resource_item
  name: (id) @name) @definition.class

(variant_items
  name: (id) @name) @definition.enum

(enum_items
  name: (id) @name) @definition.enum

(flags_items
  name: (id) @name) @definition.enum

(type_item
  alias: (id) @name) @definition.type

(func_item
  name: (id) @name) @definition.function

(resource_method
  name: (id) @name) @definition.method

(import_item
  name: (id) @name
  (extern_type
    (func_type))) @definition.function

(export_item
  name: (id) @name
  (extern_type
    (func_type))) @definition.function
