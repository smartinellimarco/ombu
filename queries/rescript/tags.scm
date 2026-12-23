(let_declaration
  (let_binding
    pattern: (value_identifier) @name
    body: (function)) @definition.function)

(external_declaration
  (value_identifier) @name) @definition.function

(type_declaration
  (type_binding
    name: (type_identifier) @name)) @definition.type

(module_declaration
  (module_binding
    (module_identifier) @name)) @definition.module

(variant_declaration
  .
  (variant_identifier) @name) @definition.constant
