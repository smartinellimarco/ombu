[
  (abstraction)
  (parenthesized)
] @indent

[
  (definition)
  (reduction)
] @indent @extend

((definition
  value: (_) @extend.prevent-once)
  (#not-eq? @extend.prevent-once ""))

(parenthesized
  ")" @outdent)

(comment) @opaque
