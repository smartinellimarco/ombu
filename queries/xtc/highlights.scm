; From Helix (MPL-2.0).

(parameter) @function

(change_port) @label

; Arguments
[
  (index)
  (hex_argument)
  (numeric_argument)
] @constant.numeric.integer

(ipv4_argument) @constant.numeric

(string_argument) @constant

(string_literal_argument) @string

(template) @variable.parameter

"," @punctuation.delimiter

[
  "["
  "]"
] @punctuation.bracket

(comment) @comment.line

(port_comment) @label
