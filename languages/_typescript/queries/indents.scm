; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(enum_declaration) @indent

; interface A
;   extends B,
;     C {
;   d: D;
; }
[
  (extends_clause)
  (extends_type_clause)
  (implements_clause)
] @indent

((_
  "interface" @anchor
  [
    (extends_type_clause)
    (interface_body)
  ] @indent))

(interface_body
  "{" @outdent)

; type A =
;   | B
((type_alias_declaration
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; a: A
;   | B
((type_annotation
  ":" @_sign
  (union_type) @_value) @indent
  (#not-same-line? @_sign @_value))

; a: A &
;   B
([
  (type_alias_declaration
    "=" @_sign
    value: [
      (intersection_type
        .
        (_) @_first)
      (union_type
        .
        (_) @_first)
    ] @indent)
  (type_annotation
    ":" @_sign
    [
      (intersection_type
        .
        (_) @_first)
      (union_type
        .
        (_) @_first)
    ] @indent)
]
  (#same-line? @_sign @indent)
  (#one-line? @_first))

; a: (
;   A
; ) &
;   B
([
  (type_alias_declaration
    "=" @_sign
    value: [
      (intersection_type
        "&" @_and
        .
        (_) @_member)
      (intersection_type
        (intersection_type
          "&" @_and
          .
          (_) @_member))
    ] @indent)
  (type_annotation
    ":" @_sign
    [
      (intersection_type
        "&" @_and
        .
        (_) @_member)
      (intersection_type
        (intersection_type
          "&" @_and
          .
          (_) @_member))
    ] @indent)
]
  (#same-line? @_sign @indent)
  (#not-same-line? @_and @_member))

; | {
;     a: A;
;   }
; | B<{
;     c: C;
;   }>
(union_type
  .
  "|" @anchor
  .
  [
    (array_type)
    (generic_type)
    (object_type)
    (parenthesized_type)
    (tuple_type)
  ] @indent.always)

(union_type
  (_) @_before
  "|" @anchor
  .
  [
    (array_type)
    (generic_type)
    (object_type)
    (parenthesized_type)
    (tuple_type)
  ] @indent.always
  (#not-same-line? @_before @anchor))

; () =>
;   | A
((function_type
  "=>" @_sign
  return_type: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; a as
;   A
((_
  [
    "as"
    "satisfies"
  ] @_sign
  .
  (_) @_type) @indent
  (#not-same-line? @_sign @_type))

; a: A =
;   b;
((public_field_definition
  name: (_) @anchor
  "=" @_sign
  [
    (comment)
    value: (_)
  ] @indent)
  (#not-same-line? @_sign @indent))

((conditional_type
  left: (_) @_condition
  consequence: (_) @_value) @indent
  (#not-same-line? @_condition @_value))

(conditional_type
  left: (_) @_condition
  consequence: [
    (generic_type)
    (object_type)
    (tuple_type)
  ] @indent.always
  (#not-same-line? @_condition @indent.always))

(conditional_type
  consequence: (_) @_consequence
  alternative: [
    (generic_type)
    (object_type)
    (tuple_type)
  ] @indent.always
  (#not-same-line? @_consequence @indent.always))

; What is left open
(ERROR
  [
    "&"
    "<"
    "as"
    "extends"
    "implements"
    "satisfies"
    "|"
  ] @indent @extend)

(ERROR
  (_) @_before
  .
  "|" @_sign
  .
  [
    "("
    "["
    "{"
  ] @opener
  (#not-same-line? @_before @_sign)) @indent @indent.always

; interface A
;   extends B {}
(ERROR
  "interface" @opener
  .
  (_) .) @indent @extend

; class A implements B,
;     C {}
(ERROR
  [
    "extends"
    "implements"
  ] @opener
  "," .) @indent @extend
