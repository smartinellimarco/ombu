; From Helix (MPL-2.0).

[
  (import
    (scoped_name) @type)
  (import_star
    (scoped_name) @namespace)
]

(adl
  (scoped_name) @namespace)

; Types
(name) @type

(type_param) @type.parameter

(type_expr
  (scoped_name) @type)

((type_expr
  (scoped_name) @type.builtin)
  (#any-of? @type.builtin "Bool"
    "ByteVector" "Double" "Float" "Int16" "Int32" "Int64" "Int8" "Json" "Nullable" "String" "StringMap"
    "TypeToken" "Vector" "Void" "Word16" "Word32" "Word64" "Word8"))

(param
  (scoped_name) @type)

(fname) @variable.other.member

; Annotations
(annon
  [
    "@"
    (scoped_name)
  ] @attribute)

[
  (decl_annon
    (scoped_name) @type)
  (field_annon
    (scoped_name) @type)
]

; Literals
(key) @variable.other.member

(string) @string

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

; Keywords
[
  "annotation"
  "newtype"
  "struct"
  "type"
  "union"
] @keyword.storage.type

[
  "import"
  "module"
] @keyword.control.import

; Signs
[
  "="
  ".*"
] @operator

[
  ","
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

(doc_comment) @comment.line.documentation
