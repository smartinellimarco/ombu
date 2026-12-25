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

; What comes after a line of a section is still in it
[
  (condition_section)
  (meta_section)
  (strings_section)
] @extend

; What is left open
(_
  ":" @extend .)
