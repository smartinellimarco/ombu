(comment) @comment.line

(fence) @punctuation.delimiter

(block_comment) @comment.block

(key) @variable.other.member

(value) @string

(title) @markup.heading

(note
  (step) @markup.quote)

; What a step needs
(ingredient
  (name) @variable)

(cookware
  (name) @type)

(timer
  (name) @label)

(quantity) @string

((quantity) @constant.numeric
  (#match? @constant.numeric "^ *=?[0-9]"))

(units) @type.builtin

(preparation) @comment

(modifier) @operator

; Signs
[
  ">>"
  "="
  ">"
  "@"
  "#"
  "~"
] @punctuation.special

(metadata
  ":" @punctuation.delimiter)

(amount
  "%" @punctuation.delimiter)

[
  "{"
  "}"
] @punctuation.bracket
