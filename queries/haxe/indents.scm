[
  (array)
  (block)
  (call_expression)
  (case_statement)
  (function_declaration)
  (map)
  (object)
  (structure_type)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque

; What comes after a case, or below its `:`, is still in it
(case_statement) @extend

(case_statement
  ":" @indent @extend)

; Bodies without braces
((conditional_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((for_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((while_statement
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))
