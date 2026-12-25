; inherits: ecma,_typescript

[
  (component_declaration
    name: (_) @name)
  (hook_declaration
    name: (_) @name)
] @definition.function

(record_declaration
  name: (_) @name) @definition.class

(opaque_type_declaration
  name: (_) @name) @definition.type
