[
  (condition_section)
  (for_expression)
  (meta_section)
  (strings_section)
  (with_expression)
] @indent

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
