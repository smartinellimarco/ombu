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
  ] @_before
  .
  (identifier) @indent @extend)

; The line after a `$` goes two levels in
(split) @extend

((text) @extend
  (#match? @extend "\\$\\s*$"))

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

; What is left open
((ERROR) @indent @extend
  (#match? @extend "\\$\\s*$"))

