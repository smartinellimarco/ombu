[
  (args)
  (array)
  (arraypatterns)
  (foreach
    "(" @anchor)
  (funcdef)
  (if)
  (index)
  (object)
  (objectkeyval)
  (objectpatterns)
  (parenthesized)
  (reduce
    "(" @anchor)
  (string_interp)
  (suffix)
] @indent

[
  ")"
  "]"
  "elif"
  "else"
  "end"
  "then"
  "}"
] @outdent

; ( .a
; | .b
; )
((parenthesized
  "(" @anchor
  .
  (_) @_first) @align
  (#same-line? @anchor @_first))

; def f:
;   1
; ;
(funcdef
  ";" @outdent)

; What is left open
(ERROR
  [
    "def"
    "foreach"
    "if"
    "reduce"
    "try"
  ] @opener) @indent @extend

(ERROR
  [
    ":"
    "as"
    "|"
  ] @indent @extend)

[
  (raw_string)
  (string)
] @opaque
