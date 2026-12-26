[
  (alt)
  (class_instance)
  (data_constructor)
  (exp_ado)
  (exp_apply)
  (exp_case)
  (exp_do)
  (exp_infix)
  (exp_lambda)
  (foreign_import)
  (function)
  (pat_apply)
  (pat_field)
  (record_field)
  (record_field_update)
  (record_update)
  (row_field)
  (signature)
  (statement)
  (type_apply)
] @indent

; class A :: B -> C
; class A b
[
  (class_declaration
    "class" @anchor)
  (data
    "data" @anchor)
  (newtype
    "newtype" @anchor)
  (type_alias
    "type" @anchor)
] @indent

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
  (comment)*
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

(exp_if
  "else" @anchor
  .
  (exp_if) @align)

; let
;   a = b
; in
;   a
(exp_let_in) @align @anchor

((exp_let_in
  [
    "in"
    "let"
  ] @anchor
  .
  (comment)*
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

; let a = b
;     c = d
([
  (exp_let_in
    "let" @_open
    .
    (declarations
      .
      (_) @anchor) @align.always)
  (let
    "let" @_open
    .
    (declarations
      .
      (_) @anchor) @align.always)
]
  (#same-line? @_open @anchor))

; a
;   :: forall b
;    . c
((_
  "::" @anchor
  [
    (forall
      "." @align)
    (_
      (forall
        "." @align))
  ])
  (#first-on-line? @anchor)
  (#first-on-line? @align)
  (#offset! @anchor 0 1 0 0))

[
  (exp_do)
  (class_declaration)
  (class_instance
    (where))
  (exp_case)
] @extend

; a = b
;   where
;   c = d
(_
  (where) @anchor
  .
  (declarations) @extend)

; [ a
;     b
; , c
; ]
(constraints
  "(" @anchor) @align

(exp_parens
  "(" @anchor) @align

(exports
  "(" @anchor) @align

(import_list
  "(" @anchor) @align

(pat_parens
  "(" @anchor) @align

(row_type
  "(" @anchor) @align

(type_parens
  "(" @anchor) @align

(exp_array
  "[" @anchor) @align

(pat_array
  "[" @anchor) @align

(pat_fields
  "{" @anchor) @align

(record_literal
  "{" @anchor) @align

(record_type_literal
  "{" @anchor) @align

(record_updates
  "{" @anchor) @align

; ( a b
;     c
; )
((_
  [
    "("
    "."
    "="
    "["
    "{"
    "|"
    (comma)
    (operator)
  ] @_open
  .
  (_) @align.always @anchor)
  (#match? @_open "^.$")
  (#first-on-line? @_open)
  (#same-line? @_open @anchor))

((_
  [
    "("
    "."
    "="
    "["
    "{"
    "|"
    (comma)
    (operator)
  ] @_open
  .
  (_) @align.always @anchor @indent)
  (#match? @_open "^.$")
  (#first-on-line? @_open)
  (#same-line? @_open @anchor)
  (#kind-eq? @anchor
    "data_constructor" "exp_ado" "exp_apply" "exp_case" "exp_do" "exp_infix" "exp_lambda" "pat_apply" "pat_field" "pat_infix"
    "record_field" "record_field_update" "record_update" "row_field" "type_apply" "type_infix"))

; -> a
;      { b :: c }
([
  (type_infix
    (type_operator) @_open
    .
    (type_apply) @align.always @anchor @indent)
  (type_infix
    (type_operator) @_open
    .
    (type_infix
      .
      (type_apply) @align.always @anchor @indent))
]
  (#first-on-line? @_open))

; | a =
;     b
([
  (guard_equation
    (guards
      "|" @_open
      .
      (_) @anchor))
  (gdpat
    (guards
      "|" @_open
      .
      (_) @anchor))
] @align.always @indent
  (#first-on-line? @_open))

((guards
  "|" @anchor) @align.always
  (#first-on-line? @anchor))

([
  (guard_equation
    (guards
      "|" @_open))
  (gdpat
    (guards
      "|" @_open))
] @indent
  (#not-first-on-line? @_open))

; a
;   $
;     b
((exp_infix
  (operator) @anchor
  .
  (_) @indent)
  (#first-on-line? @anchor)
  (#not-same-line? @anchor @indent))

[
  ")"
  "]"
  "}"
] @outdent

; What goes on below
; a
;   b
((exp_name) @indent @extend
  (#first-on-line? @indent)
  (#has-parent? @indent "function" "gdpat" "guard_equation" "statement"))

; a
;   <> b
((exp_infix
  (operator) @anchor) @extend
  (#first-on-line? @anchor))

; a
;   :: b
;   -> c
((signature
  "::" @anchor) @align @extend
  (#first-on-line? @anchor))

; data A
;   = B
((data
  [
    "="
    "|"
  ] @anchor
  .
  (data_constructor)
  .) @align @extend
  (#first-on-line? @anchor))

; What is left open
; [ a
(ERROR
  [
    "["
    "{"
  ] @opener @anchor
  .
  (_)) @align @extend

(_
  (ERROR
    "{" @opener @anchor
    .
    (field_name)
    "="
    .)
  .
  (_)
  .) @align @extend

; a b
;   | c
((purescript
  (ERROR
    (variable) @opener
    .
    (patterns)?
    .) @indent @extend)
  (#first-on-line? @opener))

; a
;   :: forall b
((ERROR
  "::" @anchor
  .
  "forall" @align @extend)
  (#first-on-line? @anchor)
  (#offset! @anchor 0 1 0 0))

(ERROR
  [
    "do"
    "in"
    "let"
    "of"
  ] @indent @extend)

; One that starts a line has below it what is in its column
((ERROR
  (where) @indent @extend)
  (#not-first-on-line? @indent))

(ERROR
  [
    "->"
    "::"
    "="
    "else"
    "then"
    (operator)
  ] @indent @extend .)

; | a
; , b =
;     c
(ERROR
  (guards
    "|"
    .
    (_) @anchor)
  .
  [
    "->"
    "="
  ] @align @indent.always @extend
  .)

; module A
;   ( b
(ERROR
  [
    "instance"
    "module"
  ]
  "(" @opener @anchor) @align @extend

[
  (comment)
  (triple_quote_string)
] @opaque

; module A
;   (b) where
((purescript
  "module"
  .
  (qualified_module)
  .
  (where) @_end) @indent @extend
  (#eq? @_end ""))
