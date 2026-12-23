; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

(package) @type

(extras
  (package) @variable.parameter)

(version_cmp) @operator

(version) @string.special

(marker_var) @variable.builtin

(marker_op) @keyword.operator

(option) @attribute

(argument) @string

(path) @string.special.path

(url) @string.special.url

(env_var) @constant

(quoted_string) @string

(linebreak) @constant.character.escape

"=" @operator

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

[
  ","
  ";"
  "@"
] @punctuation.delimiter

[
  "${"
  "}"
] @punctuation.special
