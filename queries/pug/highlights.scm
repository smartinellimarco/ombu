; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Tags
(tag_name) @tag

[
  (class)
  (id)
] @label

(attribute_name) @attribute

(self_close_slash) @punctuation.bracket

[
  (doctype_name)
  "doctype"
] @keyword.directive

; Files
(include
  (keyword) @keyword.control.import)

(extends
  (keyword) @keyword.control.import)

(filename) @string.special.path

; Mixins, blocks and filters
(mixin_definition
  (keyword) @keyword.function)

(mixin_name) @function

(mixin_use
  "+" @operator)

(mixin_attributes
  (attribute_name) @variable.parameter)

[
  (block_append
    (keyword) @keyword)
  (block_definition
    (keyword) @keyword)
  (block_prepend
    (keyword) @keyword)
]

(block_name) @label

(filter
  ":" @punctuation.special)

(filter_name) @function.macro

; Control
[
  (case
    (keyword) @keyword.control.conditional)
  (conditional
    (keyword) @keyword.control.conditional)
  (when
    (keyword) @keyword.control.conditional)
]

[
  (each
    (keyword) @keyword.control.repeat)
  (while
    (keyword) @keyword.control.repeat)
]

; Values
(attribute
  "=" @operator)

[
  (quoted_attribute_value)
  (quoted_javascript)
] @string

[
  (buffered_code
    "=" @punctuation.special)
  (unbuffered_code
    "-" @punctuation.special)
  (unescaped_buffered_code
    "!=" @punctuation.special)
]

[
  "#{"
  "}"
] @punctuation.special

[
  "("
  ")"
] @punctuation.bracket

[
  ","
  "."
  ":"
  "|"
] @punctuation.delimiter

(comment) @comment.line
