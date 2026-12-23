; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

; Keys
(struct_field
  "." @punctuation.delimiter)

(struct_field
  key: (_) @variable.other.member)

(dict_field
  key: (string) @variable.other.member)

; Values
(array_elem
  [
    (line_string)
    (string)
  ] @string)

(dict_field
  value: [
    (line_string)
    (string)
  ] @string)

(document
  [
    (line_string)
    (string)
  ] @string)

(struct_field
  value: [
    (line_string)
    (string)
  ] @string)

(union
  [
    (line_string)
    (string)
  ] @string)

(escape_sequence) @constant.character.escape

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^(-?[0-9_]+([.]|[eE])|-?inf|nan)"))

(enum) @type.enum.variant

(union
  (enum) @constructor)

; Signs
"=" @operator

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

(struct
  "." @punctuation.bracket)
