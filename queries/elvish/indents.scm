[
  (exception_capture)
  (for)
  (if)
  (lambda)
  (list)
  (map)
  (output_capture)
  (try)
  (while)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

; What is left without its }
(ERROR
  "{" @indent @extend)
