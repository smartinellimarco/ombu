; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(section
  (identifier) @tag)

(section
  [
    "["
    "]"
  ] @punctuation.bracket)

(attribute
  (identifier) @attribute)

(property
  (path) @variable.other.member)

(constructor
  (identifier) @constructor)

[
  (string)
  (string_name)
] @string

(pair
  .
  (string) @variable.other.member)

(string_name) @string.special.symbol

((attribute
  (identifier) @_name
  (string) @string.special.path)
  (#eq? @_name "path"))

((attribute
  (identifier) @_name
  (string) @type)
  (#eq? @_name "type"))

(integer) @constant.numeric.integer

(float) @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

"=" @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line
