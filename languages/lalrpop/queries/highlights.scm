[
  "enum"
  "type"
] @keyword.storage.type

[
  "dyn"
  "extern"
  "grammar"
  "in"
  "mut"
  "pub"
] @keyword.storage.modifier

[
  "for"
  "where"
] @keyword

[
  "else"
  "if"
  "match"
] @keyword.control.conditional

(shebang_attribute) @attribute

(attribute
  "#" @punctuation.special)

(attribute
  name: (identifier) @attribute)

(attribute_argument
  name: (identifier) @attribute)

; What a rule is called, and its uses
(nonterminal
  name: (_) @function)

[
  (escape)
  (symbol_name)
] @function

(macro_call
  name: (identifier) @function.macro)

(macro_parameters
  (identifier) @type.parameter)

; The tokens
(terminal) @constant

(binding
  name: (identifier) @variable)

(tuple_name
  name: (identifier) @variable)

(condition
  (identifier) @variable)

(parameter
  name: (identifier) @variable.parameter)

(field_pattern
  name: (identifier) @variable.other.member)

; Types
(type_identifier) @type

((type_identifier) @type.builtin
  (#any-of? @type.builtin
    "String" "bool" "char" "f32" "f64" "i128" "i16" "i32" "i64" "i8" "isize" "str" "u128" "u16" "u32"
    "u64" "u8" "usize"))

(namespace) @namespace

(type_parameters
  (type_identifier) @type.parameter)

; `Token::Plus`, of an enum
(conversion
  pattern: (path
    (type_identifier) @type.enum.variant))

(_
  (path
    (type_identifier) @type.enum.variant)
  .
  [
    "("
    "{"
  ])

(lifetime) @label

; Literals
[
  (string)
  (regex)
] @string

(regex_content) @string.regexp

(escape_sequence) @constant.character.escape

(character) @constant.character

[
  (error)
  (location)
  "=>@L"
  "=>@R"
  "_"
] @constant.builtin

(placeholder) @variable.builtin

[
  "!="
  "!~"
  "&"
  "*"
  "+"
  "->"
  ".."
  "="
  "=="
  "=>"
  "=>?"
  "?"
  "~~"
] @operator

[
  "("
  ")"
  "<"
  ">"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  ":"
  "::"
  ";"
] @punctuation.delimiter

(line_comment) @comment.line

(block_comment) @comment.block
