; From Helix (MPL-2.0).

[
  (body)
  (definitions)
  (future)
  (handle)
  (list)
  (map)
  (nested_package_definition)
  (option)
  (param_list)
  (result)
  (result_list)
  (stream)
  (tuple)
] @indent

[
  ")"
  ">"
  "}"
] @outdent

; What is left open
(ERROR
  [
    "("
    "<"
    "{"
  ] @indent @extend)

(block_comment) @opaque
