; From Helix (MPL-2.0).

(identifier) @variable

; Chips
[
  (chip_definition
    name: (identifier) @type)
  (builtin_body
    chip_name: (identifier) @type)
  (part
    chip_name: (identifier) @type)
]

; Pins: the ones of the chip, and the ones of its parts
[
  (in_section
    input_pin_name: (identifier) @variable.parameter)
  (in_section
    input_pin_name: (bus_identifier
      (identifier) @variable.parameter))
  (out_section
    output_pin_name: (identifier) @variable.parameter)
  (out_section
    output_pin_name: (bus_identifier
      (identifier) @variable.parameter))
]

(connection
  part_pin: (identifier) @variable.other.member)

((connection
  chip_pin: (identifier) @constant.builtin.boolean)
  (#any-of? @constant.builtin.boolean "false" "true"))

(number) @constant.numeric.integer

; Keywords
"CHIP" @keyword.storage.type

[
  "BUILTIN"
  "CLOCKED"
  "IN"
  "OUT"
  "PARTS"
] @keyword

; Signs
"=" @operator

[
  ","
  ":"
  ";"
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

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/[*][*][^*/]"))
