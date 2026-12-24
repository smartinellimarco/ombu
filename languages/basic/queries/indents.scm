; inherits: _basic

; What is left open
(ERROR
  [
    "function"
    "sub"
    "type"
    (do_clause)
    (for_clause)
    (if_clause)
    (while_clause)
  ] @opener) @indent @extend
