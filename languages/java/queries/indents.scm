; inherits: _semicolon
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(switch_block_statement_group) @indent

[
  (block_comment)
  (string_literal)
] @opaque

; What goes below a `case`, before it has anything
(switch_block_statement_group
  ":" @indent @extend)

((binary_expression) @indent
  (#not-first-on-line? @indent))

(ternary_expression) @indent

; class A⏎ extends B, void a()⏎ throws C
([
  (class_declaration
    [
      (permits)
      (super_interfaces)
      (superclass)
    ] @indent)
  (constructor_declaration
    (throws) @indent)
  (enum_declaration
    (super_interfaces) @indent)
  (interface_declaration
    [
      (extends_interfaces)
      (permits)
    ] @indent)
  (method_declaration
    (throws) @indent)
  (record_declaration
    (super_interfaces) @indent)
] @anchor)

((return_statement
  "return" @anchor
  (_) @indent)
  (#not-same-line? @anchor @indent))

(switch_rule
  "->" @anchor
  (expression_statement) @indent)

; A body without braces
([
  (do_statement
    "do" @anchor
    body: (_) @indent)
  (enhanced_for_statement
    "for" @anchor
    body: (_) @indent)
  (for_statement
    "for" @anchor
    body: (_) @indent)
  (if_statement
    "if" @anchor
    consequence: (_) @indent)
  (while_statement
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block"))

((if_statement
  "else" @anchor
  alternative: (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "if_statement"))

; a
;     .b()
([
  (array_access)
  (field_access)
  (method_invocation)
  (method_reference)
] @indent
  (#breaks-in? @indent "field_access" "method_invocation"))

; What goes below its sign
((variable_declarator
  "=" @_sign
  value: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((assignment_expression
  "=" @_sign
  right: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

((lambda_expression
  "->" @_sign
  body: (_) @_value) @indent
  (#not-same-line? @_sign @_value))

; What comes after a case is still in it, until something leaves it
(switch_block_statement_group) @extend

(switch_block_statement_group
  [
    (break_statement)
    (continue_statement)
    (return_statement)
    (throw_statement)
    (yield_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  (identifier) @anchor
  .
  (formal_parameters)
  .
  (throws) @indent)

(ERROR
  [
    "if"
    "switch"
    "while"
  ] @opener
  .
  (parenthesized_expression) @indent @extend)

(ERROR
  "for" @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "->"
    ":"
    "="
    "?"
    "do"
    "else"
  ] @indent @extend)

; Nothing ended the statement
(ERROR
  [
    (method_invocation)
    (object_creation_expression)
    (variable_declarator)
  ] @indent @extend)

; class A
;     extends B
(ERROR
  [
    "class"
    "interface"
    "record"
  ] @opener
  .
  (identifier) .) @indent @extend

(ERROR
  "class" @opener
  .
  (identifier)
  .
  (superclass) @extend .) @indent

; class A implements
;     B,
;     C {}
(ERROR
  [
    "extends"
    "implements"
  ] @indent @extend .)

(ERROR
  [
    "extends"
    "implements"
  ] @opener
  "," .) @indent @extend

; class A
;     implements B,
;         C {}
[
  (extends_interfaces)
  (super_interfaces)
] @indent
