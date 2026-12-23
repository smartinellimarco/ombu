; inherits: html
; From Helix (MPL-2.0).

(php_statement) @rainbow.scope

[
  "!!}"
  "{!!"
  "{{"
  "}}"
] @rainbow.bracket

[
  (envoy "{{")
] @rainbow.scope
