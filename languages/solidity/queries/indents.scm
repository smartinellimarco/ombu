[
  (assembly_statement)
  (block_statement)
  (error_declaration)
  (event_definition)
  (import_directive)
  (struct_expression)
  (yul_function_call)
] @indent

(call_expression
  "(" @anchor) @indent

(emit_statement
  "(" @anchor) @indent

(call_argument
  "{") @indent

(function_definition
  "(" @anchor) @indent

(constructor_definition
  "(" @anchor) @indent

(modifier_definition
  "(" @anchor) @indent

(return_type_definition) @indent

; Below a sign
([
  (assignment_expression
    "=" @anchor
    right: (_) @indent)
  (constant_variable_declaration
    "=" @anchor
    value: (_) @indent)
  (state_variable_declaration
    "=" @anchor
    value: (_) @indent)
  (variable_declaration_statement
    "=" @anchor
    value: (_) @indent)
]
  (#not-same-line? @anchor @indent))

; uint a = b &&
;     c
[
  (call_argument
    (expression
      (binary_expression) @indent))
  (constant_variable_declaration
    (expression
      (binary_expression) @indent))
  (state_variable_declaration
    (expression
      (binary_expression) @indent))
  (variable_declaration_statement
    (expression
      (binary_expression) @indent))
]

; contract A is
;     B,
;     C
; {
([
  (contract_declaration
    (inheritance_specifier) @indent)
  (interface_declaration
    (inheritance_specifier) @indent)
] @anchor
  (#first-on-line? @indent))

(return_statement) @indent

; a
;     ? b
;     : c
(ternary_expression
  .
  (_) @anchor
  "?" @opener) @indent

; function a(
;     b
; )
;     internal
; {
[
  (constructor_definition
    body: (function_body
      "{" @outdent))
  (function_definition
    body: (function_body
      "{" @outdent))
  (modifier_definition
    body: (function_body
      "{" @outdent))
]

; a
;   .b()
;   .c()
([
  (array_access)
  (call_expression)
  (member_expression)
  (slice_access)
] @indent
  (#breaks-in? @indent "member_expression"))

; A body without braces
([
  (do_while_statement
    "do" @anchor
    body: (statement
      (_) @indent))
  (for_statement
    "for" @anchor
    body: (statement
      (_) @indent))
  (if_statement
    "if" @anchor
    body: (statement
      (_) @indent))
  (while_statement
    "while" @anchor
    body: (statement
      (_) @indent))
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block_statement"))

[
  (comment)
  (string)
] @opaque

; What is left open
(ERROR
  [
    ":"
    "="
    "?"
    "do"
    "else"
    "is"
    "return"
  ] @indent @extend)

((ERROR
  (_) @_first
  .
  [
    "!="
    "&&"
    "*"
    "+"
    "-"
    "/"
    "<"
    "<="
    "=="
    ">"
    ">="
    "||"
  ] @indent @extend)
  (#not-first-on-line? @_first))

(ERROR
  [
    "if"
    "while"
  ] @opener
  "(" @_before
  .
  (_)
  .
  ")" @indent @extend)

(ERROR
  "for" @opener
  "("
  ")" @indent @extend)
