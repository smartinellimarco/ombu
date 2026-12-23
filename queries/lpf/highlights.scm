; From Helix (MPL-2.0).

[
  "BLOCK"
  "FREQUENCY"
  "IOBUF"
  "LOCATE"
  "SYSCONFIG"
] @keyword

[
  "COMP"
  "PORT"
  "SITE"
] @keyword.storage.type

[
  "HZ"
  "KHZ"
  "MHZ"
] @type

(block
  (identifier) @constant)

(key_value
  (identifier) @constant)

(key_value
  .
  (identifier) @variable.other.member)

(string) @string

((number) @constant.numeric.integer)

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

"=" @operator

";" @punctuation.delimiter

(line_comment) @comment.line
