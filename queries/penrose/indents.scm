[
  (argument_list)
  (block)
  (list)
  (parameter_list)
  (tuple)
  (vector)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

((comment) @opaque
  (#match? @opaque "^/[*]"))
