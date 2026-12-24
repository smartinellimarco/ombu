; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (jsx_element)
  (jsx_self_closing_element)
] @indent

; (jsx_element)/(jsx_self_closing_element) indent everything after the opening
; `<tag`, including the line that closes the tag. Pull those closing tokens back
; to the tag's own column (as ecma does for `}`/`)`/`]`): the `</tag>` of an
; element, the `/>` of a self-closing tag, and the `>` of an opening tag whose
; attributes wrap onto their own lines. Each only fires when the token begins a
; line, so single-line tags are unaffected.
(jsx_closing_element) @outdent
(jsx_self_closing_element "/>" @outdent)
(jsx_opening_element ">" @outdent)

(jsx_expression) @indent

(ternary_expression
  condition: (_) @_condition
  consequence: [
    (jsx_element)
    (jsx_self_closing_element)
  ] @indent.always
  (#not-same-line? @_condition @indent.always))

(ternary_expression
  consequence: (_) @_consequence
  alternative: [
    (jsx_element)
    (jsx_self_closing_element)
  ] @indent.always
  (#not-same-line? @_consequence @indent.always))

(ERROR
  "<" @opener
  .
  [
    (identifier)
    (member_expression)
  ]) @indent @extend

; What is left open
; What is left open
(ERROR
  (jsx_opening_element) @opener) @indent @extend

(ERROR
  "<" @opener
  .
  [
    (identifier)
    (member_expression)
  ]) @indent @extend

(ERROR
  (_) @_before
  .
  [
    ":"
    "?"
  ] @_sign
  .
  "<" @opener
  (#not-same-line? @_before @_sign)) @indent @indent.always
