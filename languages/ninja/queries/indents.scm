[
  (build)
  (default)
  (include)
  (pool)
  (rule)
  (subninja)
  (text)
] @indent

; What a rule says goes on until another statement, and most builds say nothing
[
  (build
    (body))
  (pool)
  (rule)
] @extend

(ERROR
  [
    "pool"
    "rule"
  ]
  .
  (identifier) @indent @extend)

; The line after a `$` goes two levels in
(split) @extend

[
  (dependencies)
  (outputs)
  (targets)
  (text)
] @indent.always

(include
  (path) @indent.always)

(subninja
  (path) @indent.always)
