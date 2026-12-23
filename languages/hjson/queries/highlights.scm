(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[^xX]*[.eE]"))

[
  (multiline_string)
  (string)
  (unquoted_string)
] @string

(pair
  key: (_) @variable.other.member)

(escape_sequence) @constant.character.escape

[
  ","
  ":"
] @punctuation.delimiter

[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
