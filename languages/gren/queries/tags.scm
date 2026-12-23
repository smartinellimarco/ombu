; From Helix (MPL-2.0).

(file
  (value_declaration
    (function_declaration_left
      .
      (lower_case_identifier) @name)) @definition.function)

(type_declaration
  name: (upper_case_identifier) @name) @definition.type

(type_alias_declaration
  name: (upper_case_identifier) @name) @definition.type

(union_variant
  name: (upper_case_identifier) @name) @definition.constant

(port_annotation
  name: (lower_case_identifier) @name) @definition.function

(module_declaration
  name: (upper_case_qid) @name) @definition.module
