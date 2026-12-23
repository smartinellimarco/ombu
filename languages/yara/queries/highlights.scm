; From Helix (MPL-2.0).

(identifier) @variable

; Rules
(rule_definition
  name: (identifier) @type)

(tag_list
  [
    (identifier)
    (tag)
  ] @label)

(meta_definition
  key: (identifier) @variable.other.member)

(string_identifier) @variable

; Keywords
"rule" @keyword.storage.type

[
  "global"
  "private"
] @keyword.storage.modifier

[
  "import"
  "include"
] @keyword.control.import

[
  "condition"
  "meta"
  "strings"
] @markup.heading

"for" @keyword.control.repeat

[
  "and"
  "contains"
  "endswith"
  "icontains"
  "iendswith"
  "imatches"
  "in"
  "istartswith"
  "matches"
  "not"
  "of"
  "or"
  "startswith"
] @keyword.operator

(quantifier
  [
    "all"
    "any"
    "none"
  ] @keyword.operator)

"them" @variable.builtin

[
  (entrypoint_keyword)
  (filesize_keyword)
] @variable.builtin

(string_modifiers) @keyword.storage.modifier

; Literals
(string_literal) @string

(text_string) @string

(import_statement
  (string_literal) @namespace)

(include_statement
  (string_literal) @string.special.path)

(regex_string) @string.regexp

(escape_sequence) @constant.character.escape

(hex_byte) @constant.numeric.integer

(hex_wildcard) @operator

(hex_jump
  (integer_literal) @constant.numeric.integer)

(integer_literal) @constant.numeric.integer

(size_unit) @type

(boolean_literal) @constant.builtin.boolean

; Signs
[
  "!="
  "%"
  "*"
  "+"
  "-"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  "\\"
] @operator

[
  (string_count
    "#")
  (string_length
    "!")
  (string_offset
    "@")
] @operator

(hex_alternative
  "|" @operator)

".." @operator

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

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
