; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(struct_name
  (identifier) @type)

(unit_struct) @constant.builtin

(enum_variant
  (identifier) @type.enum.variant)

(struct_entry
  .
  (identifier) @variable.other.member)

(string) @string

(map_entry
  .
  (string) @variable.other.member)

(char) @constant.character

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(negative
  "-" @constant.numeric)

(boolean) @constant.builtin.boolean

(line_comment) @comment.line

(block_comment) @comment.block

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
