([
  (block_comment)
  (line_comment)
] @injection.content
  (#set! injection.language "comment"))

; HOL
((quotation_exp) @injection.content
  (#match? @injection.content "^(“|‘)")
  (#offset! @injection.content 0 3 0 -3)
  (#set! injection.language "hol"))

((quotation_exp) @injection.content
  (#match? @injection.content "^`[^`]")
  (#offset! @injection.content 0 1 0 -1)
  (#set! injection.language "hol"))

((quotation_exp) @injection.content
  (#match? @injection.content "^``")
  (#offset! @injection.content 0 2 0 -2)
  (#set! injection.language "hol"))

(theorem_dec
  (quoted_text) @injection.content
  (#set! injection.language "hol"))

(definition_dec
  (quoted_text) @injection.content
  (#set! injection.language "hol"))

(definition_dec
  "Datatype"
  (quoted_text) @injection.content
  (#set! injection.language "hol-datatype"))
