; From nvim-treesitter (Apache-2.0).

[
  (condition)
  (module)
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
  (comment)
  (raw_string_literal)
] @opaque
