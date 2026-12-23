; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(tag_name) @keyword

(type) @type

(identifier) @variable

(tag
  (identifier) @variable.parameter)

(optional_identifier
  .
  (identifier) @variable.parameter)

((tag
  (tag_name) @_name
  (identifier) @function)
  (#any-of? @_name "@callback" "@func" "@function" "@method"))

((tag
  (tag_name) @_name
  (identifier) @variable.other.member)
  (#any-of? @_name "@prop" "@property"))

((tag
  (tag_name) @_name
  (identifier) @type)
  (#any-of? @_name "@class" "@constructor" "@enum" "@interface" "@template" "@typedef"))

(number) @constant.numeric

(inline_tag
  (description) @markup.link.label)

(code_block) @markup.raw.block

(code_block_language) @label

"```" @punctuation.bracket

[
  "#"
  "."
  ":"
  "~"
] @punctuation.delimiter

"=" @operator

[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
