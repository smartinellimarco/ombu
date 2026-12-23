; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

[
  "exec"
  "exec-once"
  "exec-shutdown"
  "execr"
  "execr-once"
] @keyword

"source" @keyword.control.import

(source
  (string) @string.special.path)

(section
  (name) @namespace)

(section
  device: (device_name) @string.special)

(keyword
  (name) @keyword)

(assignment
  (name) @variable.other.member)

(window_rule
  (name) @function)

(variable) @variable

"$" @punctuation.special

[
  (string)
  (string_literal)
] @string

(source
  (string) @string.special.path)

(boolean) @constant.builtin.boolean

(mod) @constant.builtin

(number) @constant.numeric

(angle) @constant.numeric

[
  (hex)
  (legacy_hex)
] @constant.numeric

"deg" @type

[
  "rgb"
  "rgba"
] @function.builtin

[
  "+"
  "-"
  "="
] @operator

[
  ","
  ":"
  ";"
  "@"
  "x"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
