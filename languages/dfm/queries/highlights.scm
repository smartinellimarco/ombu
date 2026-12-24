; Keywords
[
  "end"
  "inherited"
  "inline"
  "item"
  "object"
] @keyword

; Names
(object
  name: (identifier) @variable)

(type_identifier) @type

(property_name
  (identifier) @variable.other.member)

(name) @constant

; Font.Style = [fsBold]
(set
  (name) @constant)

; A component of this form or of another: `ActiveControl = Edit1`, `Images = DataModule1.Icons`
((name) @variable
  (#not-match? @variable "^[a-z]+[A-Z]|^[A-Z][A-Z0-9_]+$"))

; OnClick = Button1Click
((property
  name: (property_name) @_event
  value: (name) @function)
  (#match? @_event "(^|\\.)On[A-Z]"))

; Values
(boolean) @constant.builtin.boolean

(nil) @constant.builtin

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^-?[0-9]+\\."))

(string) @string

[
  (character)
  (escape_sequence)
] @constant.character.escape

(bytes) @constant.numeric.integer

; Signs
[
  "+"
  "="
] @operator

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
