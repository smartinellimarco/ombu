; inherits: ecma,_typescript,_jsx

[
  (match_body)
  (mixins_clause)
] @indent

((record_declaration
  "record" @anchor
  [
    (class_body)
    (implements_clause)
  ] @indent))

(object_type
  "|}" @outdent)

; 1 =>
;   a
((match_case
  "=>" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; opaque type A =
;   B
((opaque_type_declaration
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; What is left open
(ERROR
  "{|" @indent @extend)

(ERROR
  "|" @anchor
  .
  "{|" @indent.always)

(ERROR
  "match" @opener
  .
  (arguments) @indent @extend)
