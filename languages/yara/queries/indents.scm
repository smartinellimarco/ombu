[
  (condition_section)
  (for_expression)
  (hex_alternative)
  (hex_string)
  (meta_section)
  (parenthesized_expression)
  (rule_body)
  (set)
  (strings_section)
  (values)
  (with_expression)
] @indent

[
  ")"
  "}"
] @outdent

(comment) @opaque

(string) @opaque

(ERROR
  [
    "condition"
    "meta"
    "strings"
  ] @indent @extend)

(ERROR
  "{" @indent @extend)

; What is left open
(_
  ":" @extend .)
