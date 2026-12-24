[
  (class_declaration)
  (class_instance)
  (data)
  (exp_ado)
  (exp_case)
  (exp_do)
  (exp_parens)
  (foreign_import)
  (function)
  (newtype)
  (signature)
  (type_alias)
] @indent

[
  (exp_do)
  (class_instance)
  (class_declaration)
  (exp_case)
] @extend

(alt
  "->" @anchor
  .
  (_) @indent)

; [ a
; , b
; ]
(exp_array
  "[" @anchor) @align

(record_literal
  "{" @anchor) @align

(record_type_literal
  "{" @anchor) @align

(import_list
  "(" @anchor) @align

(exports
  "(" @anchor) @align

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque
