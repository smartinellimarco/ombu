; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(block_comment) @comment.block

(metadata) @string

; What a step needs
(ingredient
  (name) @variable)

(cookware
  (name) @type)

(timer
  (name) @label)

(quantity) @string

((quantity) @constant.numeric
  (#match? @constant.numeric "^[0-9]"))

(units) @type.builtin

; Signs
(metadata
  ">>" @punctuation.special)

(metadata
  ":" @punctuation.delimiter)

(ingredient
  "@" @punctuation.special)

(cookware
  "#" @punctuation.special)

(timer
  "~" @punctuation.special)

(amount
  "%" @punctuation.delimiter)

[
  "{"
  "}"
] @punctuation.bracket
