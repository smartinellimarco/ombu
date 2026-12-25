; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(tag_name) @keyword

(tag
  "@" @keyword)

; Types
[
  (named_type)
  (type_name)
] @type

((named_type) @type.builtin
  (#any-of? @type.builtin "any"
    "Array" "bigint" "boolean" "Boolean" "false" "Function" "never" "null" "number" "Number" "object" "Object" "string"
    "String" "symbol" "this" "true" "undefined" "unknown" "void"))

(any_type) @type.builtin

(type_parameter) @type.parameter

; Names
(parameter
  (name) @variable.parameter)

(predicate
  (name) @variable.parameter)

(tuple_element
  (name) @variable.other.member)

(member
  (name) @variable.other.member)

(computed_key
  (name) @variable)

; @param a, @param [a=1]
(tag
  (name) @variable.parameter)

(tag
  (optional_name
    (name) @variable.parameter))

((tag
  (tag_name) @_tag
  [
    (name) @variable.other.member
    (optional_name
      (name) @variable.other.member)
  ])
  (#match? @_tag "^@(attr|member|prop)"))

((tag
  (tag_name) @_tag
  (name) @constant)
  (#any-of? @_tag "@const" "@constant"))

((tag
  (tag_name) @_tag
  (type_name) @function)
  (#eq? @_tag "@callback"))

; @fires a#b, @see a.b
[
  (path)
  (reference)
] @markup.link.label

((tag
  (tag_name) @_tag
  (path) @function)
  (#any-of? @_tag "@func" "@function" "@host" "@method"))

((tag
  (tag_name) @_tag
  (path) @namespace)
  (#any-of? @_tag "@exports" "@external" "@module" "@namespace" "@requires"))

([
  (path)
  (reference)
] @markup.link.url
  (#match? @markup.link.url "^[a-z]+://"))

(inline_tag
  (text) @markup.link.text)

; Values
[
  (number)
  (default_value)
] @constant.numeric

((default_value) @constant
  (#not-match? @constant "^-?[.]?[0-9]"))

((default_value) @constant.builtin
  (#any-of? @constant.builtin "null" "undefined"))

((default_value) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

(string) @string

((default_value) @string
  (#match? @string "^[\"'`]"))

; Code
(code) @markup.raw.block

(language) @label

"```" @punctuation.bracket

; Words
[
  "as"
  "asserts"
  "extends"
  "in"
  "infer"
  "is"
  "keyof"
  "new"
  "typeof"
  "unique"
] @keyword.operator

"function" @keyword.function

"import" @keyword.control.import

"readonly" @keyword.storage.modifier

(comment) @comment.line

; Signs
[
  "!"
  "&"
  "+?"
  "-?"
  "..."
  "="
  "=>"
  "?"
  "|"
] @operator

[
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

(conditional_type
  ":" @operator)

[
  "("
  ")"
  "<"
  ">"
  "["
  "[]"
  "]"
  "{"
  "}"
] @punctuation.bracket
