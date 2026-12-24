[
  (comment)
  (control)
  (embedded)
  (output)
  (tag)
  (text_block)
] @indent @extend

; A tag with its text or its code on its line has nothing below
(tag
  [
    "/"
    (interpolation)
    (text)
  ]
  .) @extend.prevent-once

((text_block
  (text)) @extend.prevent-once
  (#one-line? @extend.prevent-once))

(output
  (ruby)
  .) @extend.prevent-once

(tag
  (output
    (ruby)
    .)
  .) @extend.prevent-once

(control
  .
  "-"
  .
  (ruby)
  .) @extend.prevent-once

(attributes) @indent

(attributes
  [
    ")"
    "]"
    "}"
  ] @outdent)

; What is left open
((control) @extend
  (#match? @extend "^-\\s*(case|for|if|unless|until|while)\\b"))

((control) @extend
  (#match? @extend "\\bdo\\b[^\\n]*$"))

[
  (comment_text)
  (engine_text)
  (html_line)
] @opaque
