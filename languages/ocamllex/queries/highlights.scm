; From nvim-treesitter (Apache-2.0).

[
  "and"
  "as"
  "let"
  "parse"
  "refill"
  "rule"
  "shortest"
] @keyword

(lexer_entry_name) @function

(lexer_argument) @variable.parameter

(regexp_name) @constant

(aliased_regexp
  "as"
  (regexp_name) @variable)

[
  (any)
  (eof)
] @constant.builtin

(character) @constant.character

(string) @string

(escape_sequence) @constant.character.escape

[
  "#"
  "*"
  "+"
  "-"
  "="
  "?"
  "^"
  "|"
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.block
