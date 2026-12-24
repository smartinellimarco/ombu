; inherits: python
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (directive)
  (module_definition)
  (rule_definition)
  (rule_import)
] @indent

[
  (module_definition)
  (rule_definition)
  (rule_import
    body: (_))
] @extend

; What a directive is given goes on after a comma, or when there is nothing yet
(directive
  ":"
  .) @extend

(directive
  arguments: (directive_arguments
    ","
    .)) @extend

(directive
  body: (_)) @extend

; What is left open
(_
  ":" @extend .)
