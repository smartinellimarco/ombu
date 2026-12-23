[
  (condition_section)
  (for_expression)
  (for_of_expression)
  (hex_alternative)
  (hex_string)
  (meta_section)
  (parenthesized_expression)
  (rule_body)
  (string_set)
  (strings_section)
] @indent

[
  ")"
  "}"
] @outdent

(comment) @opaque

(ERROR
  [
    "condition"
    "meta"
    "strings"
  ] @indent @extend)

(ERROR
  "{" @indent @extend)
