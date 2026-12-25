; inherits: bash

[
  (foreach_statement)
  (repeat_statement)
] @indent

"end" @outdent

(ERROR
  [
    "foreach"
    "repeat"
  ] @opener) @indent @extend
