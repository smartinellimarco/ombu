[
  (interface_ansi_header
    name: (_) @name)
  (interface_nonansi_header
    name: (_) @name)
] @definition.interface

[
  (module_ansi_header
    name: (_) @name)
  (module_nonansi_header
    name: (_) @name)
  (package_declaration
    name: (_) @name)
  (program_ansi_header
    name: (_) @name)
  (program_nonansi_header
    name: (_) @name)
] @definition.module

[
  (class_declaration
    name: (_) @name)
  (covergroup_declaration
    name: (_) @name)
  (interface_class_declaration
    name: (_) @name)
] @definition.class

[
  (function_body_declaration
    name: (_) @name)
  (task_body_declaration
    name: (_) @name)
  (property_declaration
    name: (_) @name)
  (sequence_declaration
    name: (_) @name)
] @definition.function

(type_declaration
  type_name: (_) @name) @definition.type

(text_macro_definition
  (text_macro_name
    (simple_identifier) @name)) @definition.macro
