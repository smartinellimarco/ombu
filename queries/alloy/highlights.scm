; From Helix (MPL-2.0).

(identifier) @variable

; A block of the file is a keyword, and one inside it the type of what it says
(source_file
  (block
    name: (identifier) @keyword))

(block
  (block
    name: (identifier) @type))

(block
  label: (string) @label)

(attribute
  name: (_) @variable.other.member)

(function
  name: (identifier) @function)

(string) @string

(number) @constant.numeric

(boolean) @constant.builtin.boolean

(null) @constant.builtin

"=" @operator

[
  ","
  "."
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
