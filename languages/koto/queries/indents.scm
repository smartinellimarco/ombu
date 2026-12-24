; From Helix (MPL-2.0).

[
  (call_args)
  (list)
  (map)
  (parenthesized)
  (tuple)
] @indent

; Blocks go on until a line comes back
[
  (for)
  (loop)
  (match)
  (switch)
  (until)
  (while)
] @indent @extend

[
  (if
    (else
      (block)))
  (if
    (else_if
      then: (block)))
  (if
    then: (block))
  (match_arm
    then: (block))
  (switch_arm
    then: (block))
] @indent @extend

(try) @indent @extend

[
  (function
    body: (block))
  (assign
    rhs: (map_block))
  (entry_block
    value: (map_block))
] @indent @extend

; What waits for its block
[
  (function
    !body)
  (if
    !then)
  (else_if
    !then)
] @indent @extend

[
  "catch"
  "else"
  "else if"
  "finally"
] @outdent

[
  ")"
  "]"
  "}"
] @outdent

[
  (break)
  (continue)
  (return)
  (throw)
] @extend.prevent-once

; What is left open
(ERROR
  [
    "for"
    "if"
    "loop"
    "match"
    "switch"
    "try"
    "until"
    "while"
  ] @opener) @indent @extend

(ERROR
  [
    "->"
    "="
  ] @indent @extend)

(ERROR
  "else" @outdent)

(entry_block
  ":" @indent @extend .)

[
  (comment)
  (string)
] @opaque
