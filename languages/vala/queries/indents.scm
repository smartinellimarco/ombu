[
  (array_creation_expression)
  (block)
  (class_declaration)
  (enum_declaration)
  (errordomain_declaration)
  (initializer)
  (interface_declaration)
  (namespace_declaration)
  (object_initializers)
  (property_declaration)
  (struct_declaration)
  (switch_section)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(verbatim_string) @opaque

; Each of what goes between parentheses and may be long
[
  (creation_method_declaration
    "(" @anchor)
  (method_call_expression
    "(" @anchor)
  (method_declaration
    "(" @anchor)
  (object_creation_expression
    "(" @anchor)
] @indent

(switch_statement
  "{" @anchor) @indent

(switch_section
  [
    (break_statement)
    (continue_statement)
    (return_statement)
    (throw_statement)
  ] @extend.prevent-once
  .)

; A body of one statement, without braces
((_
  ")"
  .
  (comment)*
  .
  (_) @indent) @anchor
  (#kind-eq? @anchor "for_statement" "foreach_statement" "if_statement" "while_statement")
  (#not-kind-eq? @indent "block"))

((else_statement
  (_) @indent) @anchor
  (#not-kind-eq? @indent "block" "if_statement"))

; A chain that goes on in the next line
((member_access_expression
  (_) @_object
  "." @_dot) @indent
  (#one-line? @_object)
  (#not-same-line? @_object @_dot))

((local_declaration
  (assignment
    "=" @_sign
    .
    (comment)*
    .
    (_) @_value)) @indent
  (#not-same-line? @_sign @_value))

; What comes after a case is still in it, until something leaves it
(switch_section) @extend

(switch_section
  [
    (break_statement)
    (continue_statement)
    (return_statement)
    (throw_statement)
  ] .) @extend.prevent-once

; What is left open
(ERROR
  [
    "for"
    "foreach"
    "if"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

(ERROR
  [
    "="
    "else"
  ] @indent @extend)

((comment) @opaque
  (#match? @opaque "^/[*]"))
