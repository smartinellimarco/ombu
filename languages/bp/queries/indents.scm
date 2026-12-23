; From nvim-treesitter (Apache-2.0).

[
  (condition)
  (list_expression)
  (map_expression)
  (module)
  (select_cases)
  (select_expression)
  (select_pattern)
  (select_value)
] @indent

; cmd: "one " +
;     "two",
(binary_expression
  right: [
    (identifier)
    (interpreted_string_literal)
    (raw_string_literal)
  ]) @indent

[
  ")"
  "]"
  "}"
] @outdent

[
  (comment)
  (raw_string_literal)
] @opaque
