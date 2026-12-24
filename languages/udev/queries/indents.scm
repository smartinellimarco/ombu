[
  (ERROR)
  (rule)
] @indent

; A rule goes on after a `\`, and until it does something it is an error
(linebreak) @extend

((ERROR) @extend
  (#match? @extend "\\\\\\s*$"))
