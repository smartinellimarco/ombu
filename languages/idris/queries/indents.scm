[
  (bind_pattern)
  (exp_case)
  (exp_do)
  (exp_parens)
  (function)
  (mutual)
  (namespace)
  (statement)
] @indent

; export
; data A where
;   B
[
  (data
    "data" @anchor)
  (implementation
    (implementation_head
      (interface_name) @anchor))
  (interface
    "interface" @anchor)
  (record
    "record" @anchor)
  (signature
    (colon) @anchor)
] @indent

[
  (exp_case)
  (exp_do)
  (implementation)
  (interface)
  (namespace)
] @extend

([
  (data
    (where))
  (function
    (where))
  (record
    (where))
] @extend)

; a = b
;   where
;     c
(function
  (where) @anchor
  .
  (declarations) @indent @extend)

; [ a
; , b
; ]
(exp_list
  "[" @anchor) @align

; if a
;    then b
;    else c
((exp_if
  "if" @anchor
  "then" @_then) @align
  (#not-same-line? @anchor @_then)
  (#offset! @anchor 0 3 0 3))

; if a then
;   b
; else
;   c
((exp_if
  "if" @anchor
  "then" @_then) @align
  (#same-line? @anchor @_then))

((exp_if
  [
    "else"
    "then"
  ] @anchor
  .
  (_) @indent)
  (#not-same-line? @anchor @indent))

(exp_if
  "else" @anchor
  (exp_else
    .
    (exp_if) @align .))

; do a
;    b
((exp_do
  "do" @_do
  .
  (statement) @anchor) @align
  (#same-line? @_do @anchor))

; data A = B
;        | C
((data
  "=" @_is @anchor
  .
  (_) @_first) @align
  (#same-line? @_is @_first))

; let a = b
;     c = d
(let
  (declarations
    .
    (_) @anchor) @align)

[
  ")"
  "]"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "->"
    "="
    "do"
    "else"
    "let"
    "of"
    "then"
    (where)
  ] @indent @extend)

(ERROR
  (arrow_separator) @indent @extend .)

(statement
  (operator) .) @extend

((exp_if
  "else" @anchor
  (exp_else
    (literal
      (number) @_nothing)) @indent @extend)
  (#eq? @_nothing ""))

; if a
((ERROR
  "if" @opener @anchor
  .
  (_) .) @align @extend
  (#offset! @anchor 0 3 0 3))

(comment) @opaque
