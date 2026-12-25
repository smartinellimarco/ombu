; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (element)
  (script_element)
  (style_element)
] @indent

(self_closing_tag) @indent

; <a><b
;     c="d"
;   ></b></a>
((element
  (start_tag) @_outer
  (element
    [
      (self_closing_tag)
      (start_tag)
    ] @indent.always))
  (#same-line? @_outer @indent.always))

((element
  (start_tag) @_outer
  (element
    (element
      [
        (self_closing_tag)
        (start_tag)
      ] @indent.always)))
  (#same-line? @_outer @indent.always))

(end_tag) @outdent

; The element opens the level, and says where the `>` goes
(start_tag
  "<" @opener)

; What follows `>` in its line goes with it, inside: `>text</a`
((element
  (start_tag
    ">" @outdent)
  .
  (_) @_next)
  (#not-same-line? @outdent @_next))

; `>text</a>` goes under `<a`
((element
  (start_tag
    ">" @outdent)
  (end_tag
    ">" @_end))
  (#same-line? @outdent @_end))

[
  (element
    (start_tag
      ">" @outdent)
    .
    (end_tag))
  (element
    (start_tag
      ">" @outdent)
    .)
  (ERROR
    (start_tag
      ">" @outdent))
  (script_element
    (start_tag
      ">" @outdent))
  (style_element
    (start_tag
      ">" @outdent))
]

(self_closing_tag
  "/>" @outdent)

(end_tag
  ">" @outdent)

(comment) @opaque

; What is left open
; An element with no `</a>` goes on, and in an error it is only its start
((element
  (start_tag
    (tag_name) @_tag)
  .) @extend
  (#not-any-of? @_tag
    "area" "base" "br" "col" "command" "embed" "hr" "img" "input" "keygen" "link" "meta" "param" "source" "track"
    "wbr"))

((element
  (start_tag)
  (_) @_last
  .) @extend
  (#not-kind-eq? @_last "end_tag"))

((ERROR
  (start_tag
    (tag_name) @_tag) @opener) @indent @extend
  (#not-any-of? @_tag
    "area" "base" "br" "col" "embed" "hr" "img" "input" "link" "meta" "param" "source" "track" "wbr"))

; The blanks of these are of their text
((element
  (start_tag
    (tag_name) @_tag)) @opaque
  (#any-of? @_tag "pre" "textarea"))
