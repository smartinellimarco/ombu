; inherits: _semicolon
[
  (array_creation_expression)
  (class_declaration)
  (enum_declaration)
  (errordomain_declaration)
  (interface_declaration)
  (namespace_declaration)
  (property_declaration)
  (struct_declaration)
  (switch_section)
] @indent

(verbatim_string) @opaque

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
  (#kind-eq? @anchor "elseif_statement" "for_statement" "foreach_statement" "if_statement" "while_statement")
  (#not-kind-eq? @indent "block"))

((do_statement
  "do" @anchor
  .
  (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block"))

((else_statement
  "else" @anchor
  (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "if_statement"))

; a
;   .b()
;   .c()
([
  (element_access_expression)
  (member_access_expression)
  (method_call_expression)
] @indent
  (#breaks-in? @indent "member_access_expression"))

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

; Some have them with the code and some in the first column
(directive) @aside

(directive
  [
    (if_directive)
    (elif_directive)
    (else_directive)
  ]) @opener

(directive
  [
    (elif_directive)
    (else_directive)
    (endif_directive)
  ]) @closer

((comment) @opaque
  (#match? @opaque "^/[*]"))

; class A : B,
;     C {}
(ERROR
  [
    "class"
    "interface"
  ] @_before
  .
  (unqualified_type)
  .
  ":" @indent @extend .)

(ERROR
  [
    "class"
    "interface"
  ] @_before
  .
  (unqualified_type)
  .
  ":" @opener
  "," .) @indent @extend
