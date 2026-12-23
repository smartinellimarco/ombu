; From nvim-treesitter (Apache-2.0).

[
  (tag_name)
  "exclude"
  "include"
] @keyword

(identifier) @variable

(param_tag
  parameter_name: (identifier) @variable.parameter)

(parameter
  name: (identifier) @variable.parameter)

(serial_field_tag
  field_name: (identifier) @variable.other.member)

; What a tag refers to
(type
  (identifier) @type)

((type
  (identifier) @namespace
  .
  ".")
  (#match? @namespace "^\\s*[a-z]"))

(module
  (identifier) @namespace)

(type_parameter
  (identifier) @type.parameter)

[
  (boolean_type)
  (floating_point_type)
  (integral_type)
] @type.builtin

(member
  (identifier) @variable.other.member)

((member
  (identifier) @constant)
  (#match? @constant "^\\s*[A-Z][A-Z0-9_]*$"))

(method
  (identifier) @function.method)

((method
  (identifier) @constructor)
  (#match? @constructor "^\\s*[A-Z]"))

[
  (fragment)
  (url)
] @markup.link.url

(system_property
  (identifier) @variable.other.member)

; {@snippet lang="java" id="a" : ...}
(attribute
  name: (identifier) @attribute)

(attribute_value
  (identifier) @string)

[
  (indexword)
  (string_literal)
] @string

[
  (bare_format_string)
  (literal_format_string)
] @string.special

(unsigned_integer) @constant.numeric.integer

[
  (code)
  (literal)
] @markup.raw.inline

(snippet_line) @markup.raw.block

; Signs
"=" @operator

"..." @operator

[
  "#"
  "##"
  ","
  "."
  "/"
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

(param_tag
  [
    "<"
    ">"
  ] @punctuation.bracket)
