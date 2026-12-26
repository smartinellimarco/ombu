; inherits: _semicolon
; a
;   .b()
;   .c()
([
  (call_expression)
  (member_expression)
] @indent
  (#breaks-in? @indent "member_expression"))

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

; A body without braces
([
  (do_expression
    "do" @anchor
    body: (_) @indent)
  (for_expression
    "for" @anchor
    body: (_) @indent)
  (if_expression
    "if" @anchor
    consequence: (_) @indent)
  (while_expression
    "while" @anchor
    body: (_) @indent)
]
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "object"))

((if_expression
  "else" @anchor
  alternative: (_) @indent)
  (#first-on-line? @indent)
  (#not-kind-eq? @indent "block" "object" "if_expression"))

((function_declaration
  body: (_) @_body) @indent
  (#not-kind-eq? @_body "block"))

; What has no `;` yet goes on below
((block
  (_) @indent @extend .)
  (#not-match? @extend "[:;}]\\s*$|^(@|//|/[*])"))

; What is left open
(ERROR
  [
    "for"
    "if"
    "while"
  ] @opener
  "("
  ")" @indent @extend)

; function a():B
;   return c;
(ERROR
  [
    (parameters)
    (type)
  ] @indent @extend .)

(ERROR
  (parameters) @opener
  .
  ":"
  .
  (identifier) .) @indent @extend

(ERROR
  [
    "="
    "=>"
    "do"
    "else"
  ] @indent @extend)

; class A
;     extends B {}
(class_declaration
  "class" @anchor
  (heritage) @indent)

(ERROR
  [
    "extends"
    "implements"
  ] @indent @extend .)

((ERROR
  "class" @opener
  (heritage) @extend .) @indent
  (#first-on-line? @extend))
