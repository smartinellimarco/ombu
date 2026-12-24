; From Helix (MPL-2.0).

[
  (block)
  (call_body)
  (class_body)
  (list)
  (map)
  (parameter_list)
] @indent

[
  ")"
  "]"
  "}"
] @outdent

(call_expression
  "(") @indent

[
  (comment)
  (raw_string)
] @opaque
