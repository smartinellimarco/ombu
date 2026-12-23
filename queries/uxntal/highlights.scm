; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Opcodes, and the macros written as they are
(opcode) @keyword.operator

((identifier) @function.macro
  (#match? @function.macro "^[A-Z][A-Z0-9-_/<>]*$"))

(macro
  "%" @keyword.directive
  .
  (identifier) @function.macro)

; @label, &sublabel and where they are named
(label
  "@" @punctuation.special
  (identifier) @label)

(rune_char) @punctuation.special

(rune
  (identifier) @label)

(sublabel_reference
  .
  (identifier) @namespace
  "/" @punctuation.delimiter
  (identifier) @label)

[
  (absolute_pad_operation)
  (relative_pad_operation)
] @constant.numeric.integer

(absolute_pad_operation
  "|" @punctuation.special)

(relative_pad_operation
  "$" @punctuation.special)

(include) @string.special.path

(include
  "~" @keyword.control.import)

; Literals
[
  (hex_lit_value)
  (number)
] @constant.numeric.integer

(hex_literal
  "#" @punctuation.special)

(raw_ascii) @string

[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.block
