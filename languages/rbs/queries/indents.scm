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

; What is left open
((class_type
  (class_name) .) @indent @extend
  (#match? @extend "^(class|module)"))

(ERROR
  [
    "class"
    "interface"
    "module"
  ] @opener) @indent @extend

(inline_type
  (inline_class_annotation)) @indent @extend
