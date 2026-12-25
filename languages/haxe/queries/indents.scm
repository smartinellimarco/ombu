[
  (access)
  (arguments)
  (array)
  (block)
  (class_body)
  (enum_body)
  (map)
  (object)
  (parameters)
  (parenthesized_expression)
  (structure_type)
  (switch_body)
] @indent

; a
;   .b()
;   .c()
([
  (call_expression)
  (member_expression)
] @indent
  (#breaks-in? @indent "member_expression"))

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque

; What comes after a case is still in it, until something leaves it
(case) @indent @extend

(case
  [
    (break)
    (continue)
    (return_expression)
    (throw_expression)
  ] .) @extend.prevent-once

; Bodies without braces
((if_expression
  consequence: (_) @_body) @indent
  (#not-kind-eq? @_body "block")
  (#not-kind-eq? @_body "object"))

((if_expression
  "else" @indent
  .
  alternative: (_) @_body)
  (#not-kind-eq? @_body "block")
  (#not-kind-eq? @_body "if_expression"))

(if_expression
  "else" @outdent)

((for_expression
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((while_expression
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((function_declaration
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))
