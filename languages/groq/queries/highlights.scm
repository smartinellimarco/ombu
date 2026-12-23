; Names. One with no `.` before it is an attribute of the document

(identifier) @variable.other.member

(parameter) @variable.parameter

[
  (parent)
  (star)
  (this)
] @variable.builtin

; Every function with no namespace is of the language
(function_call
  function: (identifier) @function.builtin)

(scoped_identifier
  namespace: (identifier) @namespace
  name: (identifier) @function)

((scoped_identifier
  namespace: (identifier) @_namespace
  name: (identifier) @function.builtin)
  (#any-of? @_namespace
    "array"
    "dateTime"
    "delta"
    "diff"
    "documents"
    "geo"
    "global"
    "math"
    "media"
    "pt"
    "releases"
    "sanity"
    "string"
    "text"
    "user"))

; Literals

(string) @string

(attribute
  name: (string) @variable.other.member)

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
  "asc"
  "desc"
] @keyword

"fn" @keyword.function

((function_call
  function: (identifier) @keyword.control.conditional)
  (#eq? @keyword.control.conditional "select"))

[
  "in"
  "match"
] @keyword.operator

; Signs

[
  "!"
  "!="
  "%"
  "&&"
  "*"
  "**"
  "+"
  "-"
  "->"
  ".."
  "..."
  "/"
  "<"
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  "|"
  "||"
] @operator

(star
  "*" @variable.builtin)

[
  ","
  "."
  ":"
  "::"
  ";"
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
