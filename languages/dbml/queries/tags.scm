[
  (table_definition
    name: (_) @name)
  (table_partial_definition
    name: (_) @name)
] @definition.class

(enum_definition
  name: (_) @name) @definition.enum

[
  (project_definition
    name: (_) @name)
  (table_group_definition
    name: (_) @name)
] @definition.module

(column_definition
  name: (_) @name) @definition.field
