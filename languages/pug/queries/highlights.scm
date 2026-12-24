; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Tags
(tag_name) @tag

[
  (class)
  (id)
] @label

(attribute_name) @attribute

"&attributes" @attribute

(self_close_slash) @punctuation.bracket

[
  "doctype"
  (doctype_name)
] @keyword.directive

; Files
[
  "extends"
  "include"
] @keyword.control.import

(filename) @string.special.path

; Mixins, blocks and filters
"mixin" @keyword.function

(mixin_name) @function

"+" @operator

(parameter
  (identifier) @variable.parameter)

[
  "append"
  "block"
  "prepend"
  "yield"
] @keyword

(block_name) @label

(filter_name) @function.macro

; Control
[
  "case"
  "default"
  "else"
  "if"
  "unless"
  "when"
] @keyword.control.conditional

[
  "each"
  "for"
  "in"
  "of"
  "while"
] @keyword.control.repeat

(each
  (identifier) @variable)

(path) @variable.other.member

; Values
(quoted_attribute_value) @string

(attribute
  [
    "!="
    "="
  ] @operator)

(parameter
  [
    "..."
    "="
  ] @operator)

(buffered_code
  "=" @punctuation.special)

(unbuffered_code
  "-" @punctuation.special)

(unescaped_buffered_code
  "!=" @punctuation.special)

[
  "!{"
  "#["
  "#{"
] @punctuation.special

(nested_tag
  [
    "!="
    "="
  ] @punctuation.special)

(interpolation
  "}" @punctuation.special)

(nested_tag
  "]" @punctuation.special)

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
