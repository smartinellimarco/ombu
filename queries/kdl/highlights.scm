; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(node
  name: (identifier) @tag)

(node
  name: (identifier
    (string) @tag))

(prop
  key: (identifier) @attribute)

(type
  name: (identifier) @type)

((type
  name: (identifier) @type.builtin)
  (#any-of? @type.builtin
    "base64" "base85" "country-2" "country-3" "country-subdivision" "currency" "date" "date-time" "decimal"
    "decimal128" "decimal64" "duration" "email" "f32" "f64" "hostname" "i128" "i16" "i32" "i64" "i8"
    "idn-email" "idn-hostname" "ipv4" "ipv6" "irl" "irl-reference" "isize" "regex" "time" "u128" "u16" "u32"
    "u64" "u8" "url" "url-reference" "url-template" "usize" "uuid"))

(value
  (string) @string)

(multi_line_string) @string

[
  (escape)
  (escaped_whitespace)
] @constant.character.escape

[
  (keyword_number)
  (number)
] @constant.numeric.integer

(number
  [
    (decimal)
    (exponent)
  ]) @constant.numeric.float

(boolean) @constant.builtin.boolean

[
  "null"
  "#null"
] @constant.builtin

(version) @keyword.directive

"=" @operator

";" @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

(single_line_comment) @comment.line

(multi_line_comment) @comment.block

; `/-` leaves out what follows it
[
  (node_children_comment)
  (node_comment)
  (node_field_comment)
] @comment.block

(node
  .
  (node_comment)) @comment.block

(node_field
  .
  (node_field_comment)) @comment.block
