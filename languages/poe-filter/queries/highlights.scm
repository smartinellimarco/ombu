; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

[
  "Hide"
  "Minimal"
  "Show"
] @keyword

(continue) @keyword.control

"Import" @keyword.control.import

"Optional" @keyword.storage.modifier

; What an item has, and what is done with it
(condition
  (name) @variable.other.member)

(action
  (name) @function.builtin)

; Values
(string) @string

(file) @string.special.path

(boolean) @constant.builtin.boolean

[
  (number)
  (sockets)
] @constant.numeric.integer

[
  (colour)
  (disable)
  (influence)
  (quality)
  (rarity)
  (shape)
  "Temp"
] @constant.builtin

(operator) @operator
