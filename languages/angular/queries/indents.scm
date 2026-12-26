; inherits: html

[
  (arrow_function)
  (bracket_expression)
  (event_binding)
  (icu_case)
  (interpolation)
  (let_statement)
  (pair)
  (pipe_call)
  (pipe_expression)
  (property_binding)
  (structural_directive)
  (ternary_expression)
  (two_way_binding)
] @indent

[
  (event_binding
    "\"" @outdent)
  (property_binding
    "\"" @outdent)
  (structural_directive
    "\"" @outdent)
  (two_way_binding
    "\"" @outdent)
]

; What is left open
; The quotes of an attribute
(ERROR
  "=" @_before
  .
  "\"" @opener) @indent @extend

(ERROR
  "{{" @opener) @indent @extend

; {{
;   "a"
;     | b
((ERROR
  (string) @indent @extend .)
  (#first-on-line? @indent))

(comment) @opaque

; <a
;     b="c"
(ERROR
  "<" @opener
  .
  (tag_name)) @indent @extend
