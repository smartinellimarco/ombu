(struct
  name: (identifier) @name) @definition.struct

(union
  name: (identifier) @name) @definition.enum

[
  (struct_field
    key: (identifier) @name)
  (union_field
    key: (identifier) @name)
] @definition.field
