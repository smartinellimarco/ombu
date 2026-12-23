(struct
  (name) @name) @definition.struct

(union
  (name) @name) @definition.union

[
  (newtype
    (name) @name)
  (type_alias
    (name) @name)
] @definition.type

(adl
  (scoped_name) @name) @definition.module
