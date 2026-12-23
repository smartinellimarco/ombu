(method
  name: (_) @name) @definition.method

[
  (error
    name: (_) @name)
  (typedef
    name: (_) @name)
] @definition.type

(interface_declaration
  name: (_) @name) @definition.interface
