[
  (arguments)
  (array)
  (hash)
  (parameters)
] @indent

[
  ")"
  "]"
] @outdent

; Its braces take the blanks before them
([
  (output_directive
    .
    _
    .
    (_) @anchor)
  (statement_directive
    .
    _
    .
    (_) @anchor)
] @indent)

[
  "%}"
  "-%}"
  "-}}"
  "}}"
] @outdent

(comment) @opaque

(hash
  "}" @outdent)
