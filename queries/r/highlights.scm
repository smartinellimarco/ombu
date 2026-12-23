; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

; Members and parameters
(extract_operator
  rhs: (identifier) @variable.other.member)

(namespace_operator
  lhs: (identifier) @namespace)

(parameters
  (parameter
    name: (identifier) @variable.parameter))

(arguments
  (argument
    name: (identifier) @variable.parameter))

; Functions
(binary_operator
  lhs: [
    (identifier)
    (string)
  ] @function
  operator: [
    "<-"
    "<<-"
    "="
  ]
  rhs: (function_definition))

(binary_operator
  lhs: (function_definition)
  operator: [
    "->"
    "->>"
  ]
  rhs: (identifier) @function)

(call
  function: (identifier) @function)

(call
  function: (namespace_operator
    rhs: (identifier) @function))

(call
  function: (extract_operator
    rhs: (identifier) @function.method))

((call
  function: (identifier) @keyword.control.import)
  (#any-of? @keyword.control.import "library" "require" "source"))

((call
  function: (identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "stop" "stopifnot" "tryCatch" "warning"))

; Literals
(string) @string

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

[
  (complex)
  (float)
  (inf)
  (nan)
] @constant.numeric.float

[
  (false)
  (true)
] @constant.builtin.boolean

[
  (na)
  (null)
] @constant.builtin

[
  (dot_dot_i)
  (dots)
] @variable.builtin

((identifier) @variable.builtin
  (#any-of? @variable.builtin "." ".data" ".env" "self"))

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^#'"))

((program
  .
  (comment) @keyword.directive)
  (#match? @keyword.directive "^#!"))

; Keywords
"function" @keyword.function

[
  "else"
  "if"
] @keyword.control.conditional

[
  "for"
  "in"
  "repeat"
  "while"
  (break)
  (next)
] @keyword.control.repeat

((identifier) @keyword.control.return
  (#eq? @keyword.control.return "return"))

; Signs
[
  "!"
  "!="
  "$"
  "&"
  "&&"
  "*"
  "**"
  "+"
  "-"
  "->"
  "->>"
  "/"
  ":="
  "<"
  "<-"
  "<<-"
  "<="
  "="
  "=="
  ">"
  ">="
  "?"
  "@"
  "^"
  "special"
  "|"
  "|>"
  "||"
  "~"
] @operator

[
  "::"
  ":::"
  (comma)
] @punctuation.delimiter

(binary_operator
  operator: ":" @operator)

(function_definition
  name: "\\" @keyword.function)

[
  "("
  ")"
  "["
  "[["
  "]"
  "]]"
  "{"
  "}"
] @punctuation.bracket
