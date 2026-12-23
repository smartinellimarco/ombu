; inherits: python
; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (checkpoint_definition)
  (directive)
  (module_definition)
  (rule_definition)
  (rule_import)
  (rule_inheritance)
] @indent

[
  (checkpoint_definition)
  (module_definition)
  (rule_definition)
  (rule_import)
  (rule_inheritance)
] @extend

; A directive goes on after a comma, or when nothing follows its colon
(directive
  ":"
  .) @extend

(directive
  arguments: (directive_parameters
    ","
    .)) @extend

(directive
  body: (block)) @extend
