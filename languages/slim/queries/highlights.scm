; Tags
(tag_name) @tag

[
  (class)
  (id)
  (shortcut)
] @label

(attribute_name) @attribute

(attribute
  [
    "="
    "=="
  ] @operator)

(quoted_attribute_value) @string

(tag
  "/" @punctuation.bracket)

(whitespace_control) @punctuation.special

[
  (doctype_name)
  "doctype"
] @keyword.directive

(engine) @keyword.directive

; Text
[
  "'"
  "'<"
  "'>"
  "|"
  "|<"
  "|>"
] @punctuation.special

(quoted_attribute_value
  "'" @string)

(interpolation) @none

[
  "#{"
  "#{{"
  "}"
  "}}"
] @punctuation.special

(attributes
  "}" @punctuation.bracket)

; Code
[
  "-"
  "="
  "=<"
  "=<>"
  "=>"
  "=="
  "==<"
  "==<>"
  "==>"
] @punctuation.special

(splat
  "*" @operator)

(attribute
  [
    "="
    "=="
  ] @operator)

[
  "case"
  "else"
  "elsif"
  "if"
  "unless"
  "when"
] @keyword.control.conditional

[
  "for"
  "in"
  "until"
  "while"
] @keyword.control.repeat

[
  "begin"
  "ensure"
  "rescue"
] @keyword.control.exception

"do" @keyword.control

(control
  [
    "for"
    "until"
    "while"
  ]
  "do" @keyword.control.repeat)

(output
  [
    "for"
    "until"
    "while"
  ]
  "do" @keyword.control.repeat)

(identifier) @variable.parameter

(control
  "for"
  (parameters
    (identifier) @variable))

(literal) @string

((literal) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[0-9]"))

(parameters
  [
    "&"
    "*"
    "**"
    "="
  ] @operator)

[
  ","
  ":"
] @punctuation.delimiter

(block_start
  "|" @punctuation.bracket)

[
  "("
  ")"
  "["
  "]"
  "{"
] @punctuation.bracket

; Comments
(comment) @comment.line

((comment) @comment.block
  (#not-one-line? @comment.block))
