[
  (package_body
    name: (_) @name)
  (package_declaration
    name: (_) @name)
  (generic_instantiation
    "package"
    .
    name: (_) @name)
] @definition.module

[
  (subprogram_body
    [
      (function_specification
        name: (_) @name)
      (procedure_specification
        name: (_) @name)
    ])
  (subprogram_declaration
    [
      (function_specification
        name: (_) @name)
      (procedure_specification
        name: (_) @name)
    ])
] @definition.function

[
  (full_type_declaration
    .
    (identifier) @name)
  (private_type_declaration
    .
    (identifier) @name)
  (subtype_declaration
    .
    (identifier) @name)
  (full_type_declaration
    [
      (protected_type_declaration
        .
        (identifier) @name)
      (task_type_declaration
        .
        (identifier) @name)
    ])
] @definition.type

(object_declaration
  name: (identifier) @name
  .
  ":"
  .
  "constant") @definition.constant
