; From nvim-treesitter (Apache-2.0).

[
  "> "
  "gap> "
] @punctuation.special

(output_line) @markup.raw.block

[
  "#@exec"
  "#@local"
] @keyword.directive

[
  "#@elif"
  "#@else"
  "#@fi"
  "#@if"
] @keyword.control.conditional

(identifier) @variable

(comment) @comment.line
