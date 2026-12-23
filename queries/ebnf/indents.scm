(syntax_rule) @indent

(ERROR
  "=" @indent @extend)

(group) @indent

[
  ")"
  "]"
  "}"
] @outdent

(comment) @opaque
