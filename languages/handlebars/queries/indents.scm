; inherits: _handlebars
; What it holds comes after its first `}}`
(block
  (block_start
    [
      "}}"
      "~}}"
    ] @anchor)) @indent.always

[
  (block_end)
  (else_tag)
] @outdent

; What goes on below in an `{{else if` is at the level of the block
(else_tag
  [
    "{{"
    "{{~"
  ] @opener)

[
  (block_start)
  (mustache)
  (partial)
] @indent

[
  "}}"
  "}}}"
  "}~}}"
  "~}}"
] @outdent

; <p>{{a
;     b
;   }}</p>
((content) @_before
  .
  [
    (block
      .
      (block_start) @indent.always)
    (block_start) @indent.always
    (mustache) @indent.always
  ]
  (#match? @_before "(^|<[\\w:@.])([^<>]*[^<>/])?>[^<>\\n]*$"))

; <a><b>{{c
;       d
;     }}</b></a>
((content) @_before
  .
  [
    (block
      .
      (block_start) @indent.always)
    (block_start) @indent.always
    (mustache) @indent.always
  ]
  (#match? @_before "(^|<[\\w:@.])([^<>]*[^<>/])?><[\\w:@.]([^<>]*[^<>/])?>[^<>\\n]*$"))

; What is left open
(ERROR
  (block_start) @opener) @indent @extend

[
  (comment)
  (raw_content)
] @opaque
