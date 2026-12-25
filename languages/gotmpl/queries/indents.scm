; What an action holds comes after its first `}}`
[
  (block_action
    .
    [
      "{{"
      "{{-"
    ]
    .
    "block"
    .
    (_)
    .
    (_)
    .
    [
      "-}}"
      "}}"
    ] @anchor)
  (define_action
    .
    [
      "{{"
      "{{-"
    ]
    .
    "define"
    .
    (_)
    .
    [
      "-}}"
      "}}"
    ] @anchor)
  (if_action
    .
    [
      "{{"
      "{{-"
    ]
    .
    "if"
    .
    (_)
    .
    [
      "-}}"
      "}}"
    ] @anchor)
  (range_action
    .
    [
      "{{"
      "{{-"
    ]
    .
    "range"
    .
    (_)
    .
    [
      "-}}"
      "}}"
    ] @anchor)
  (with_action
    .
    [
      "{{"
      "{{-"
    ]
    .
    "with"
    .
    (_)
    .
    [
      "-}}"
      "}}"
    ] @anchor)
] @indent.always

; The one right in `{{if a` is what its braces hold
([
  (function_call)
  (method_call)
] @indent
  (#not-has-parent? @indent "if_action" "range_action" "with_action"))

; The braces open the line
([
  "{{"
  "{{-"
] @outdent
  .
  [
    "else"
    "end"
  ])

; What goes on below in an `{{else if` is at the level of the block
([
  "{{"
  "{{-"
] @opener
  .
  "else")

; What is left open
(ERROR
  [
    "block"
    "define"
    "if"
    "range"
    "with"
  ] @opener) @indent @extend

(comment) @opaque
