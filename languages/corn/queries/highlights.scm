; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(path_seg) @variable.other.member

(string) @string

(input) @variable

((input) @variable.builtin
  (#match? @variable.builtin "^[$]env_"))

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

[
  "in"
  "let"
] @keyword

[
  ".."
  "="
] @operator

(path
  "." @punctuation.delimiter)

[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(escape_sequence) @constant.character.escape
