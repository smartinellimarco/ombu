; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(variable) @variable

(type) @type

((type) @type.builtin
  (#any-of? @type.builtin "Bool"
    "ByteString" "Checkmark" "Day" "Double" "Int" "Int64" "Rational" "Text" "TimeOfDay" "UTCTime" "Word64"))

(constructor) @constructor

(con_unit) @constant.builtin

(module) @namespace

[
  (field_definition
    name: (variable) @variable.other.member)
  (fields
    (variable) @variable.other.member)
]

; What is said after a field
[
  (attribute_exclamation_mark)
  (attribute_name)
] @attribute

((attribute_name) @keyword.storage.modifier
  (#eq? @keyword.storage.modifier "Maybe"))

(cascade_action) @attribute

(sql_constraint_name) @label

[
  "Foreign"
  "Id"
  "Primary"
  "References"
  "deriving"
] @keyword

(string) @string

(char) @constant.character

(integer) @constant.numeric.integer

(float) @constant.numeric.float

"=" @operator

(comma) @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(comment) @comment.line
