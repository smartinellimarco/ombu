; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(string) @string

(pair
  key: (_) @variable.other.member)

(ipair
  key: (_) @variable.other.member)

(meta_pair
  key: (_) @variable.other.member)

(escape_sequence) @constant.character.escape

(esc_blob) @string

(esc_blob
  "b" @string.special)

(hex_blob) @string

(hex_blob
  "x" @string.special)

(datetime) @string.special

(number) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

[
  ","
  ":"
] @punctuation.delimiter

[
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(imap
  "i" @punctuation.special)
