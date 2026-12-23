; From nvim-treesitter (Apache-2.0).

[
  (array)
  (block)
  (call_expression)
  (case_statement)
  (class_declaration)
  (class_expression)
  (default_statement)
  (enum_declaration)
  (parenthesized_expression)
  (switch_statement)
  (table)
] @indent

[
  "]"
  "}"
] @outdent

(call_expression
  ")" @outdent)

(parenthesized_expression
  ")" @outdent)

; The parameters go up to the `)`, that has no level of its own
(function_declaration
  "(" @anchor
  .
  (parameters) @indent @extend)

(anonymous_function
  "(" @anchor
  .
  (parameters) @indent @extend)

[
  (comment)
  (verbatim_string)
] @opaque

; Where the brace has a line of its own
(class_declaration
  "{" @outdent)

(class_expression
  "{" @outdent)

(enum_declaration
  "{" @outdent)

(switch_statement
  "{" @outdent)

; What goes below a `case`, before it has anything
(case_statement
  ":" @indent @extend)

(default_statement
  ":" @indent @extend)

; Bodies without braces
((if_statement
  consequence: (_) @_body
  .) @indent
  (#not-kind-eq? @_body "block"))

((if_statement
  consequence: (_) @indent
  .
  (else_statement)) @anchor
  (#not-kind-eq? @indent "block"))

((else_statement
  alternative: (_) @_body) @indent
  (#not-kind-eq? @_body "block")
  (#not-kind-eq? @_body "if_statement"))

((for_statement
  ")"
  .
  (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((foreach_statement
  ")"
  .
  (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

((while_statement
  ")"
  .
  (_) @_body) @indent
  (#not-kind-eq? @_body "block"))
