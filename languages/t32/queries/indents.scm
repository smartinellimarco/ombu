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
