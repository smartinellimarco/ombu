; From Helix (MPL-2.0).

(message
  (message_name) @name) @definition.struct

(enum
  (enum_name) @name) @definition.enum

(service
  (service_name) @name) @definition.interface

(rpc
  (rpc_name) @name) @definition.method

(enum_field
  .
  (identifier) @name) @definition.constant

(field
  (identifier) @name) @definition.field

(map_field
  (identifier) @name) @definition.field

(package
  (full_ident) @name) @definition.module
