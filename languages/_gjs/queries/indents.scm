; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(glimmer_template) @indent

(glimmer_closing_tag) @outdent

; What is left open
(ERROR
  (glimmer_opening_tag) @opener) @indent @extend
