; From nvim-treesitter (Apache-2.0).

[
  (block)
  (class_decl)
  (interface_decl)
  (module_decl)
  (parameters)
  (record_type)
  (tuple_type)
  (type_arguments)
] @indent

[
  ")"
  "]"
  "end"
  "}"
] @outdent

; def map: () -> void
;        | () -> top
(method_member
  ":" @anchor
  (method_types) @align)

(type_alias_decl
  "=" @anchor
  (type
    (union_type)) @align)
