(procedure_declaration
  (identifier) @name) @definition.function

(overloaded_procedure_declaration
  .
  (identifier) @name) @definition.function

(struct_declaration
  .
  (identifier) @name) @definition.struct

(enum_declaration
  .
  (identifier) @name) @definition.enum

(union_declaration
  .
  (identifier) @name) @definition.type

(bit_field_declaration
  .
  (identifier) @name) @definition.type

(const_type_declaration
  .
  (identifier) @name) @definition.type

(source_file
  (const_declaration
    .
    (identifier) @name) @definition.constant)

(source_file
  (var_declaration
    .
    (identifier) @name) @definition.variable)
