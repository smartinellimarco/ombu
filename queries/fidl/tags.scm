(layout_declaration
  (identifier) @name) @definition.struct

[
  (protocol_declaration
    (identifier) @name)
  (service_declaration
    (identifier) @name)
] @definition.interface

[
  (protocol_event
    (identifier) @name)
  (protocol_method
    (identifier) @name)
] @definition.method

(const_declaration
  (identifier) @name) @definition.constant

(type_alias_declaration
  (identifier) @name) @definition.type
