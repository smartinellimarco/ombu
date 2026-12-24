; From Helix (MPL-2.0).

(identifier) @variable

; A block of the file is a keyword, and one inside it the type of what it says
(source_file
  (block
    name: (block_name
      (identifier) @keyword)))

(block
  (block
    name: (block_name
      (identifier) @type)))


(attribute
  name: (_) @variable.other.member)

(entry
  name: (_) @variable.other.member)

(field_expression
  name: (identifier) @variable.other.member)

(call_expression
  function: (identifier) @function)

; sys.env("A")
(call_expression
  function: (field_expression
    value: (identifier) @namespace
    name: (identifier) @function))

((field_expression
  value: (identifier) @variable.builtin)
  (#eq? @variable.builtin "argument"))

[
  (raw_string)
  (string)
] @string

(entry
  name: (string) @variable.other.member)

(block
  label: (string) @label)

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "^"
  "||"
] @operator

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
