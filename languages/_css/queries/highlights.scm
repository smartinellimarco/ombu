; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (comment)
  (js_comment)
] @comment.block

[
  (tag_name)
  (universal_selector)
] @tag

(nesting_selector) @variable.builtin

[
  "~"
  ">"
  "+"
  "-"
  "*"
  "/"
  "="
  "^="
  "|="
  "~="
  "$="
  "*="
] @operator

[
  "and"
  "not"
  "only"
  "or"
] @keyword.operator

(property_name) @variable.other.member

(plain_value) @constant.builtin

((property_name) @variable
  (#match? @variable "^--"))
((plain_value) @variable
  (#match? @variable "^--"))

((call_expression
  (function_name) @_name
  (arguments
    (plain_value) @string.special.url))
  (#eq? @_name "url"))

(attribute_selector
  (plain_value) @string)

(class_name) @label
(feature_name) @variable.other.member
(function_name) @function
(id_name) @label
(namespace_name) @namespace

(attribute_name) @attribute
(pseudo_element_selector (tag_name) @attribute)
(pseudo_class_selector (class_name) @attribute)

[
  "@charset"
  "@keyframes"
  "@media"
  "@namespace"
  "@supports"
  (at_keyword)
] @keyword.directive

"@import" @keyword.control.import

[
  (from)
  (to)
] @keyword

(keyword_query) @constant.builtin

(keyframes_name) @label

(unit) @type

(important) @keyword.storage.modifier

[
  "selector"
  "of"
] @keyword

; What Tailwind applies are classes
((at_rule
  .
  (at_keyword) @_keyword
  .
  (keyword_query) @label)
  (#eq? @_keyword "@apply"))

(string_value) @string

(escape_sequence) @constant.character.escape

(color_value) @constant.numeric

(integer_value) @constant.numeric.integer
(float_value) @constant.numeric.float

[
  ")"
  "("
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  ";"
  ":"
  "::"
  "."
  "|"
] @punctuation.delimiter

(id_selector
  "#" @punctuation.delimiter)
