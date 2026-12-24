[
  (bargraph)
  (environment)
  (ffunction)
  (group)
  (iteration)
  (numeric_widget)
  (pattern)
  (rec_environment)
  (route)
  (rule)
  (waveform)
] @indent

; What follows the first argument on the line of the bracket goes below it
((_
  "(" @_open
  .
  (arguments) @anchor @align)
  (#same-line? @_open @anchor))

((_
  "(" @anchor
  .
  (comment)*
  .
  (arguments) @indent)
  (#not-same-line? @anchor @indent))

((definition
  value: (_) @_value) @indent
  (#not-kind-eq? @_value "letrec_environment" "with_environment"))

((function_definition
  value: (_) @_value) @indent
  (#not-kind-eq? @_value "letrec_environment" "with_environment"))

; The `with` goes under the name it is of, and the expression one level in
([
  (definition
    value: (_
      expression: (_) @indent
      local_environment: (_)))
  (function_definition
    value: (_
      expression: (_) @indent
      local_environment: (_)))
] @anchor)

[
  ")"
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "="
    "=>"
  ] @indent @extend)

((ERROR
  .
  (identifier)
  .
  "(" @opener
  .
  (_) @anchor) @align @extend
  (#same-line? @opener @anchor))

[
  (comment)
  (string)
] @opaque
