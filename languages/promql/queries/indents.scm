[
  (function_args)
  (grouping)
  (label_selectors)
] @indent

(function_args
  ")" @outdent)

(grouping
  ")" @outdent)

(label_selectors
  "}" @outdent)

; What is in parentheses has no node of its own
(_
  "(" @anchor
  .
  (comment)*
  .
  (_) @indent
  .
  ")")

(string_literal) @opaque
