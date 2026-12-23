; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

(key) @variable.other.member

(value) @string

((value) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "disabled" "enabled" "false" "no" "true" "yes"))

((value) @constant.numeric.integer
  (#match? @constant.numeric.integer "^([+-]?[0-9]+|0[xX][0-9a-fA-F]+)$"))

((value) @constant.numeric.float
  (#match? @constant.numeric.float "^[+-]?([0-9]*\\.[0-9]+([eE][+-]?[0-9]+)?|[0-9]+[eE][+-]?[0-9]+)$"))

((value) @string.special.path
  (#match? @string.special.path "^\\.{0,2}/"))

(escape) @constant.character.escape

((index) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[0-9]+$"))

; ${name:default}, ${NAME} of the environment and ${from::secret}
(substitution
  (key) @variable)

((substitution
  (key) @constant)
  (#match? @constant "^_*[A-Z][A-Z0-9_]*$"))

(substitution
  (key) @namespace
  "::" @punctuation.special
  (secret) @string.special.symbol)

(substitution
  ":" @punctuation.special)

[
  "${"
  "}"
] @punctuation.special

(property
  [
    ":"
    "="
  ] @operator)

[
  "["
  "]"
] @punctuation.bracket

[
  "."
  "\\"
] @punctuation.delimiter
