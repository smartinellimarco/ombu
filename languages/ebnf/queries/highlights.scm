; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(syntax_rule
  name: (identifier) @function)

(terminal) @string

(special_sequence) @string.special

(integer) @constant.numeric.integer

[
  "*"
  "-"
  "="
  "|"
] @operator

[
  ","
  ";"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.block
