; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (enum_declaration)
  (interface_declaration)
  (object_type)
  (parenthesized_type)
  (tuple_type)
  (type_arguments)
  (type_parameters)
] @indent

(type_arguments
  ">" @outdent)

(type_parameters
  ">" @outdent)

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

; | {
;     a: A;
;   }
(union_type
  .
  "|" @anchor
  .
  (object_type) @indent.always)

(union_type
  (_) @_before
  "|" @anchor
  .
  (object_type) @indent.always
  (#not-same-line? @_before @anchor))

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
    "extends"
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
