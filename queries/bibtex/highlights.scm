; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (entry_type)
  (preamble_type)
  (string_type)
] @keyword.storage.type

[
  (key_brace)
  (key_paren)
] @label

(field
  name: (identifier) @variable.other.member)

(string
  name: (identifier) @constant)

; Values
(token) @string

(token
  (identifier) @constant)

(number) @constant.numeric.integer

((field
  name: (identifier) @_name
  value: (value
    (token) @string.special.url))
  (#match? @_name "^([uU][rR][lL]|[dD][oO][iI])$"))

(command_name) @function

[
  "#"
  "="
] @operator

"," @punctuation.delimiter

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

; What is outside the entries is ignored
[
  (comment)
  (junk)
] @comment.block
