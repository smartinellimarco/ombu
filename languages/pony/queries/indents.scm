; From Helix (MPL-2.0).

[
  (array)
  (behavior)
  (constructor)
  (for)
  (grouped)
  (if)
  (ifdef)
  (iftype)
  (lambda)
  (match)
  (method)
  (object)
  (recover)
  (repeat)
  (try_block)
  (tuple)
  (while)
  (with)
] @indent

[
  ")"
  "]"
  "else"
  "elseif"
  "end"
  "then"
  "until"
  "}"
] @outdent

[
  (block_comment)
  (string)
] @opaque

(entity) @indent @extend

[
  (behavior)
  (constructor)
  (method)
] @extend

(call
  (arguments
    "(" @anchor)) @indent

; The cases of a match are at its level
(match_case
  "|" @outdent)

; What is left open
(ERROR
  [
    "for"
    "fun"
    "if"
    "match"
    "repeat"
    "try"
    "while"
    "with"
  ] @opener) @indent @extend

(ERROR
  "=>" @indent @extend)

(ERROR
  [
    "else"
    "elseif"
  ] @outdent)
