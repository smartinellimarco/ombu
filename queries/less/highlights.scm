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

(attribute_selector (plain_value) @string)

(property_name) @variable.other.member

(plain_value) @constant.builtin

((property_name) @variable
  (#match? @variable "^--"))
((plain_value) @variable
  (#match? @variable "^--"))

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

[
  (important)
] @keyword.storage.modifier

[
  "selector"
] @keyword

; What Tailwind applies are classes
((at_rule
  .
  (at_keyword) @_keyword
  .
  (keyword_query) @label)
  (#eq? @_keyword "@apply"))

(string_value) @string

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

; What Less adds
(js_comment) @comment.line

((property_name) @variable
  (#match? @variable "^@"))

(variable) @variable

(declaration
  (identifier) @constant.builtin)

(interpolation
  [
    "@{"
    "}"
  ] @punctuation.special)

(interpolation
  (plain_value) @variable)

(at_keyword) @keyword.directive

((postcss_statement
  (at_keyword) @variable)
  (#not-any-of? @variable "@apply" "@layer"))

(mixin_definition
  (class_name) @function)

(mixin_statement
  (function_name
    (class_name) @function))

(call_expression
  (function_name) @function)

(rest_parameter
  "..." @operator)

(extend_statement
  ":extend" @function.builtin)

(parameter
  (variable) @variable.parameter)

(each_statement
  "each" @keyword.control.repeat)

"when" @keyword.control.conditional

[
  "@import"
  "@plugin"
] @keyword.control.import
