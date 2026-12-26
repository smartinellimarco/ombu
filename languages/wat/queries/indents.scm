[
  (block)
  (if)
  (loop)
  (try)
] @indent

"end" @outdent

(if
  "else" @outdent)

(try
  [
    "catch"
    "catch_all"
    "delegate"
  ] @outdent)

; What is left open
(ERROR
  [
    "block"
    "component"
    "func"
    "if"
    "loop"
    "module"
    "try"
  ] @opener) @indent @extend

(ERROR
  [
    "else"
    "then"
  ] @indent @extend)

(comment_block) @opaque
