[
  (element)
  (output)
  (script_element)
  (style_element)
  (self_closing_tag)
] @indent

(end_tag) @outdent

; The element opens the level, and says where the `>` goes
(start_tag
  "<" @opener)

; What follows `>` in its line goes with it, inside: `>text</c:a`
((_
  (start_tag
    ">" @outdent)
  .
  (text) @_next)
  (#match? @_next "^[ \t\r]*\n"))

; `>text</c:a>` goes under `<c:a`
((_
  (start_tag
    ">" @outdent)
  (end_tag
    ">" @_end))
  (#same-line? @outdent @_end))

(self_closing_tag
  "/>" @outdent)

(output
  "%>" @outdent)

; A `%>` goes under its `<%`, out of a block that stays open
((scriptlet
  (code) @_code
  "%>" @outdent)
  (#match? @_code "\\{[^{}]*$"))

; `<% } %>` and `<% } else { %>` go where what they close was opened
((scriptlet
  "<%" @outdent
  (code) @_code)
  (#match? @_code "^\\s*[])}]"))

; What is left open
(ERROR
  (start_tag) @opener) @indent @extend

(ERROR
  (start_tag
    ">" @outdent))

(ERROR
  "<" @opener
  .
  (tag_name)) @indent @extend

(ERROR
  "<%=" @opener) @indent @extend

(comment) @opaque
