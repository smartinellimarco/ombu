(command_name) @keyword

(direction) @keyword.storage.modifier

(options) @attribute

(language) @label

(command
  name: (identifier) @variable.parameter)

(type) @type

(label) @label

(title) @markup.heading

(path) @string.special.path

(string) @string

(value) @constant

((value) @constant.numeric.integer
  (#match? @constant.numeric.integer "^-?([0-9]+|0x[0-9a-fA-F]+)$"))

((value) @constant.builtin.boolean
  (#match? @constant.builtin.boolean "^(true|false|TRUE|FALSE)$"))

; `Store::get()`, `Store::size` and `#size`
(reference) @markup.link.text

((reference) @function
  (#match? @function "\\(\\)$"))

(uri) @markup.link.url

; Text
(emphasis) @markup.italic

(strong) @markup.bold

[
  (code)
  (code_span)
] @markup.raw.inline

[
  (declaration)
  (source)
] @markup.raw.block

((command
  (command_name) @_command
  (declaration) @constant.macro)
  (#match? @_command "[^a-z]def$"))

((command
  (command_name) @_command
  (declaration) @type)
  (#match? @_command "[^a-z]typedef$")
  (#match? @type "^\\w+$"))

((command
  (command_name) @_command
  (declaration) @variable)
  (#match? @_command "[^a-z]var$")
  (#match? @variable "^\\w+$"))

(html_tag) @tag

(escape_sequence) @constant.character.escape

"```" @punctuation.special
