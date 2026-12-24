; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(block) @indent

(block
  ")" @outdent
  .)

; One command, in the line below what holds it
((if_block
  (_) @indent) @anchor
  (#not-kind-eq? @indent "block" "comment" "elif_block" "else_block"))

((elif_block
  (_) @indent) @anchor
  (#not-kind-eq? @indent "block" "comment"))

((else_block
  (_) @indent) @anchor
  (#not-kind-eq? @indent "block" "comment"))

((while_block
  (_) @indent) @anchor
  (#not-kind-eq? @indent "block" "comment"))

((repeat_block
  (_) @indent) @anchor
  (#not-kind-eq? @indent "block" "comment" "identifier"))

((_
  (comment) @indent
  .
  (_) @_body) @anchor
  (#kind-eq? @anchor "elif_block" "else_block" "if_block" "repeat_block" "while_block")
  (#not-kind-eq? @_body "block" "comment" "elif_block" "else_block"))

; What is left open
((ERROR
  (identifier) @opener
  .
  (_)? @indent @extend)
  (#match? @opener "^(?i:else|if|repeat|rpt|while)\\s*$"))

((ERROR
  (identifier) @indent @extend)
  (#match? @indent "^(?i:else|repeat|rpt)\\s*$"))

((command_expression) @indent @extend
  (#match? @indent "^(?i:else|repeat|rpt)\\s*$"))
