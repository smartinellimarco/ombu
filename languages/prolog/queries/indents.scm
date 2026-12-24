; From Helix (MPL-2.0).

[
  (arguments)
  (braces)
  (clause)
  (dict)
  (directive)
  (list)
  (parenthesized)
] @indent

; foo(a,
;     b)
((arguments
  .
  "("
  .
  (_) @anchor) @align
  (#same-line? @align @anchor))

; X = (   a
;     ->  b
;     )
([
  (braces
    "{" @anchor
    .
    (_) @_first)
  (dict
    "{" @anchor
    .
    (_) @_first)
  (list
    "[" @anchor
    .
    (_) @_first)
  (parenthesized
    "(" @anchor
    .
    (_) @_first)
] @align @indent.always
  (#not-kind-eq? @_first "comment")
  (#same-line? @anchor @_first))

; [ a,
;   b
; ]
(items) @align @anchor

((conjunction) @align @anchor
  (#not-has-parent? @align clause conjunction directive rule))

; (  a ->
;    b
((infix
  left: (_) @anchor
  operator: (operator) @_of) @align
  (#any-of? @_of "*->" "->")
  (#same-line? @anchor @_of))

(rule
  (neck) @outdent)

[
  ")"
  "]"
  "|"
  "}"
] @outdent

; (   a
; ->  b
; ;   c
; )
((operator) @outdent
  (#any-of? @outdent "*->" "->" ";" "|"))

(source_file
  [
    (clause)
    (comment)
    (directive)
  ] @margin)

[
  (character)
  (string)
] @opaque

; What is left open
(ERROR
  [
    "-->"
    "->"
    ":-"
    ";"
  ] @indent @extend)

(ERROR
  [
    "("
    "["
    "{"
  ] @opener
  .
  (_) @anchor
  (#same-line? @opener @anchor)) @align @extend

((comment) @opaque
  (#match? @opaque "^/[*]"))
