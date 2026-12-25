; inherits: _semicolon
[
  (atomic_function)
  (atomic_statement)
  (for_statement)
  (function)
  (if_statement)
  (record_expression)
  (repeat_statement)
  (while_statement)
] @indent

[
  "elif"
  "else"
  "end"
  "fi"
  "od"
  "until"
] @outdent

(string) @opaque

; What is left open
(ERROR
  [
    "for"
    "function"
    "if"
    "repeat"
    "while"
  ] @opener) @indent @extend

(ERROR
  ":=" @indent @extend)
