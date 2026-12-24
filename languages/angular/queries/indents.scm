; inherits: html

[
  (arguments)
  (array)
  (arrow_function)
  (bracket_expression)
  (defer_triggers)
  (event_binding)
  (for_declaration)
  (group)
  (icu_case)
  (icu_expression)
  (if_condition)
  (interpolation)
  (let_statement)
  (object)
  (pair)
  (pipe_call)
  (pipe_expression)
  (property_binding)
  (statement_block)
  (structural_directive)
  (switch_body)
  (ternary_expression)
  (two_way_binding)
] @indent

[
  ")"
  "]"
  "}"
  "}}"
] @outdent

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
  "="
  .
  "\"" @opener) @indent @extend

(ERROR
  "{{" @opener) @indent @extend

(comment) @opaque
