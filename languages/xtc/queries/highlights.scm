(command
  name: (identifier) @function)

(port) @label

; Values
(string) @string

[
  (hexadecimal)
  (number)
] @constant.numeric.integer

(ip_address) @constant.numeric

(constant) @constant

((constant) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "OFF" "ON" "off" "on"))

(indexes
  (identifier) @constant)

(template) @variable.parameter

(query) @operator

(indexes
  "*" @operator)

"," @punctuation.delimiter

[
  "["
  "]"
] @punctuation.bracket

(comment) @comment.line

; ;Port: 7/1
(comment
  (field) @label)
