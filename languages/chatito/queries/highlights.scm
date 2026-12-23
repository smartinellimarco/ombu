; From nvim-treesitter (Apache-2.0).

"import" @keyword.control.import

(file) @string.special.path

(intent) @function

(slot) @type

(alias) @constant

(variation) @attribute

(variation
  "#" @punctuation.special)

; ~[a?], which can be left out
"?" @operator

; *[20%]
(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

"%" @constant.numeric.integer

(argument
  key: (string) @variable.parameter
  value: (string) @string)

(escape) @constant.character.escape

[
  "%["
  "("
  ")"
  "*["
  "@["
  "]"
  "~["
] @punctuation.bracket

[
  ","
  ":"
] @punctuation.delimiter

(comment) @comment.line
