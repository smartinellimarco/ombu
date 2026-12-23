; From Helix (MPL-2.0).

(property) @variable.other.member

[
  "="
  "+"
  ">"
] @operator

(keybind_modifier) @keyword.storage.modifier

; Values
(string) @string

(boolean) @constant.builtin.boolean

(number) @constant.numeric

(adjustment) @constant.numeric

(color) @constant.numeric

(palette_index) @constant.numeric.integer

(theme_variant
  [
    "dark"
    "light"
  ] @variable.parameter)

(env_var_name) @variable

; Files
(path_directive
  property: (property) @variable.other.member
  value: (path_value
    (string) @string.special.path))

((path_directive
  property: (property) @keyword.control.import)
  (#eq? @keyword.control.import "config-file"))

(path_value
  "?" @operator)

; Keys and what they do
(modifier_key) @constant.builtin

(key) @constant

(key_qualifier) @keyword.storage.modifier

(keybind_table) @namespace

(action_name) @function

(action_argument
  (string) @string)

((keybind_value) @function.builtin
  (#eq? @function.builtin "clear"))

(chain_operator) @keyword

(command_modifier) @keyword.storage.modifier

[
  ","
  ":"
] @punctuation.delimiter

(comment) @comment.line
