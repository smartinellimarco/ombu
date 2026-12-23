; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(method) @keyword

(version) @constant

(status) @constant.numeric.integer

(_
  section_header: _ @markup.heading)

; Keys
[
  (json_key_string)
  (key_string)
] @variable.other.member

(capture
  (key_string) @variable)

(variable_name) @variable

(_
  option_key: _ @variable.other.member)

(certificate_attribute) @variable.other.member

; Queries, filters and predicates
(_
  query_name: _ @function.builtin)

(_
  filter_key: _ @function.builtin)

[
  (function)
  (simple_filter_key)
  (simple_query)
] @function.builtin

(_
  predicate_name: _ @keyword.operator)

(simple_predicate) @keyword.operator

"not" @keyword.operator

(capture
  modifier: _ @keyword.storage.modifier)

; Literals
[
  (json_string)
  (multiline_string_content)
  (oneline_string)
  (quoted_string)
  (value_string)
] @string

(request
  (value_string) @string.special.url)

[
  (oneline_base64)
  (hexdigit)
] @string.special

[
  (filename)
  (filename_password)
] @string.special.path

[
  "base64,"
  "file,"
  "hex,"
] @keyword

(regex) @string.regexp

[
  (filename_escaped_char)
  (filename_password_escaped_char)
  (json_string_escaped_char)
  (key_string_escaped_char)
  (oneline_string_escaped_char)
  (quoted_string_escaped_char)
  (regex_escaped_char)
  (value_string_escaped_char)
] @constant.character.escape

[
  (boolean)
  (json_boolean)
] @constant.builtin.boolean

"null" @constant.builtin

(verbosity_option
  level: _ @constant.builtin)

(integer) @constant.numeric.integer

[
  (float)
  (json_number)
] @constant.numeric.float

(duration_unit) @type.builtin

(multiline_string_type) @label

(comment) @comment.line

; XML
(xml_open_tag
  (xml_name) @tag)

(xml_close_tag
  (xml_name) @tag)

(xml_self_closing_tag
  (xml_name) @tag)

(xml_attribute
  (xml_name) @attribute)

(xml_attribute_value) @string

(xml_cdata) @markup.raw.block

[
  (xml_doctype)
  (xml_prolog_tag)
] @keyword.directive

(xml_comment) @comment.block

; Signs
[
  "!="
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
] @operator

[
  ":"
  ","
  ";"
] @punctuation.delimiter

[
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(xml_open_tag
  [
    "<"
    ">"
  ] @punctuation.bracket)

(xml_close_tag
  [
    "</"
    ">"
  ] @punctuation.bracket)

(xml_self_closing_tag
  [
    "<"
    "/>"
  ] @punctuation.bracket)

[
  "`"
  "```"
  "{{"
  "}}"
] @punctuation.special
