[
  (new_rule)
  (old_rule)
] @indent

; a:
;     B
;   | C
;     D
;       { ... }
((old_rule
  .
  (_) @anchor
  (production_group) @indent.always)
  (#not-same-line? @anchor @indent.always)
  (#not-match? @indent.always "^\\|"))

(production_group
  .
  "|") @indent.always

((production_group
  .
  "|"?
  .
  (producer) @anchor
  (action) @indent.always)
  (#first-on-line? @indent.always))

(declaration
  [
    (priority_keyword)
    "%attribute"
    "%on_error_reduce"
    "%parameter"
    "%start"
    "%token"
    "%type"
  ]) @indent

(expression
  (seq_expression) @indent)

; The code of a header is in the first column
(header
  "%{" @opener)

[
  (action
    "}" @outdent)
  (new_rule
    ")" @outdent)
  (old_rule
    ")" @outdent)
  (old_rule
    ";" @outdent)
  (type
    ">" @outdent)
]

; | A
; | B { ... }
(production_group
  (_)
  "|" @outdent)

; What is left open
(ERROR
  "%{" @opener)

(ERROR
  [
    "%token"
    ":"
  ] @indent @extend)

(ERROR
  "|" @_before
  .
  (producer) @indent @extend)

[
  (comment)
  (ocaml_comment)
] @opaque
