; inherits: python
; From Helix (MPL-2.0).

(cdef_statement
  (cvar_def
    (maybe_typed_name
      name: (identifier) @name)
    (c_function_definition
      (block)))) @definition.function

(struct
  (c_identifier
    name: (identifier) @name)) @definition.struct

(enum
  (identifier) @name) @definition.enum

(cppclass
  (c_identifier
    name: (identifier) @name)) @definition.class

(ctypedef_statement
  [
    (cvar_decl
      (identifier) @name)
    (fused
      (identifier) @name)
  ]) @definition.type
