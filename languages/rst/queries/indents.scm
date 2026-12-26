; .. note:: a
;    b
[
  (citation)
  (comment)
  (directive)
  (footnote)
  (substitution_definition)
] @indent @extend

; :a: b
;    c
(field) @indent @extend

; - a
;   b
;
; but not below
;
; - a
((list_item
  "bullet"
  .
  (body) @anchor) @align @extend
  (#not-one-line? @align))

; -a  what it does
;     more
(list_item
  (option_group)
  .
  (body) @anchor) @align @extend

; a
;    b
(list_item
  (term) @anchor
  (definition) @indent @extend)

; a::
;
;    b
(_
  "::" @anchor
  .
  (literal_block) @indent @extend)

((paragraph
  "text" @indent @extend .)
  (#eq? @indent "::"))
