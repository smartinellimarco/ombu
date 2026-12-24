(identifier) @variable

(environment_variable) @variable

(self) @variable.builtin

(curry) @variable.builtin

; Classes
(class) @type

(method_definition
  name: (_) @function.method)

(class_variable
  name: (identifier) @variable.other.member)

(class_variables
  "const"
  (class_variable
    name: (identifier) @constant))

(primitive) @function.builtin

; Parameters
(parameter
  name: (identifier) @variable.parameter)

(rest_parameter
  (identifier) @variable.parameter)

(keyword_argument
  name: (key) @variable.parameter)

; Calls
(call_expression
  function: (identifier) @function)

(call_expression
  method: (identifier) @function.method)

(call_expression
  function: (class) @constructor)

[
  (assignment
    left: (identifier) @function
    right: (function))
  (assignment
    left: (environment_variable) @function
    right: (function))
  (variable
    name: (identifier) @function
    value: (function))
]

((call_expression
  function: (identifier) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "case" "if" "switch"))

((call_expression
  function: (identifier) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "do" "for" "forBy" "loop" "while"))

((call_expression
  function: (identifier) @keyword.control.exception)
  (#any-of? @keyword.control.exception "protect" "try"))

; `a max: b`
(binary_expression
  operator: (key) @function.method)

; Literals
(string) @string

(character) @constant.character

(escape_sequence) @constant.character.escape

(symbol) @string.special.symbol

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(entry
  key: (key) @variable.other.member)

(entry
  key: (symbol) @variable.other.member)

[
  (constant)
  (nil)
] @constant.builtin

(boolean) @constant.builtin.boolean

; Keywords
[
  "arg"
  "classvar"
  "const"
  "var"
] @keyword.storage.type

"while" @keyword.control.repeat

(return_statement
  "^" @keyword.control.return)

; Signs
[
  "*"
  "+"
  "-"
  "..."
  "<"
  "<-"
  "<>"
  "="
  ">"
  "`"
  "~"
  (operator)
] @operator

(environment_variable
  "~" @variable)

(range
  ".." @operator)

(array
  ".." @operator)

(index_expression
  ".." @operator)

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

[
  "#"
  "#{"
  "("
  ")"
  "["
  "]"
  "{"
  "{:"
  "{;"
  "}"
] @punctuation.bracket

(parameters
  "|" @punctuation.bracket)

(line_comment) @comment.line

(block_comment) @comment.block
