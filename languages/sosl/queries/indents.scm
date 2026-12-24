; inherits: _soql,_sosl

; What is left open
(ERROR
  [
    "FIND"
    "IN"
    "RETURNING"
    "WITH"
  ] @opener) @indent @extend

(ERROR
  .
  "," @extend)
