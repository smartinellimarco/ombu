[
  (class_instance)
  (data)
  (exp_ado)
  (exp_case)
  (exp_do)
  (foreign_import)
  (function)
  (newtype)
  (signature)
  (statement)
  (type_alias)
] @indent

(class_declaration
  "class" @anchor) @indent

((qualified_module) @anchor
  .
  (exports) @indent)

; if a then
;   b
; else
;   c
(exp_if) @align @anchor

((exp_if
  [
    "else"
    "then"
  ] @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

(exp_if
  "else" @anchor
  .
  (exp_if) @align)

[
  (exp_do)
  (class_instance)
  (class_declaration)
  (exp_case)
] @extend

(alt
  "->" @anchor
  .
  (comment)*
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

(constraints
  "(" @anchor) @align

[
  ")"
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "do"
    "let"
    "of"
    (where)
  ] @indent @extend)

(ERROR
  [
    "->"
    "::"
    "="
    "else"
    "then"
    (operator)
  ] @indent @extend .)

; module A
;   ( b
(ERROR
  [
    "instance"
    "module"
  ]
  "(" @opener @anchor) @align @extend

(comment) @opaque

; module A
;   (b) where
((purescript
  "module"
  .
  (qualified_module)
  .
  (where) @_end) @indent @extend
  (#eq? @_end ""))
