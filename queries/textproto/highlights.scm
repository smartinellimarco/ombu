; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(field_name) @variable.other.member

(extension_name
  (type_name) @type)

(any_name
  (type_name) @type)

(any_name
  (domain) @string.special.url)

(scalar_value
  (identifier) @constant)

((scalar_value
  (identifier) @constant.builtin.boolean)
  (#any-of? @constant.builtin.boolean "False" "True" "f" "false" "t" "true"))

(string) @string

(string_escape) @constant.character.escape

(number) @constant.numeric.integer

(number
  (float)) @constant.numeric.float

(scalar_value
  (signed_identifier) @constant.numeric.float)

(comment) @comment.line

; Signs
"-" @operator

[
  ","
  "."
  "/"
  ":"
  ";"
] @punctuation.delimiter

[
  (close_arrow)
  (close_square)
  (close_squiggly)
  (open_arrow)
  (open_square)
  (open_squiggly)
] @punctuation.bracket
