; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

(environment_var
  name: (identifier) @variable)

(environment_var
  (identifier) @variable.builtin
  .
  (identifier) @variable.builtin)

((local_var
  name: (identifier) @variable.builtin)
  (#any-of? @variable.builtin "super" "this"))

; Classes
[
  (class)
  (parent_class)
] @type

[
  (class_method_name)
  (instance_method_name)
] @function.method

[
  (classvar
    name: (identifier) @variable.other.member)
  (const
    name: (identifier) @constant)
  (instance_var
    name: (identifier) @variable.other.member)
]

; Parameters
(argument
  name: (identifier) @variable.parameter)

(argument
  "..." @operator)

(named_argument
  name: (identifier) @variable.parameter)

; Calls
(function_call
  name: (_) @function)

(function_call
  receiver: (_)
  "."
  name: (_) @function.method)

(function_definition
  name: (variable
    (_
      name: (identifier) @function)))

((function_call
  name: (_) @keyword.control.conditional)
  (#any-of? @keyword.control.conditional "case" "if" "switch"))

((function_call
  name: (_) @keyword.control.repeat)
  (#any-of? @keyword.control.repeat "for" "forBy" "while"))

((function_call
  name: (_) @keyword.control.exception)
  (#any-of? @keyword.control.exception "protect" "try"))

; Literals
(string) @string

(char) @constant.character

(escape_sequence) @constant.character.escape

(symbol) @string.special.symbol

[
  (integer)
  (hexinteger)
] @constant.numeric.integer

[
  (float)
  (exponential)
] @constant.numeric.float

(associative_item
  .
  (identifier) @variable.other.member)

(builtin_var) @constant.builtin

[
  "inf"
  "pi"
] @constant.builtin

"_" @variable.builtin

(method_name) @function.method

(bool) @constant.builtin.boolean

((builtin_var) @variable.builtin
  (#match? @variable.builtin "^(this|current|top)"))

; Keywords
[
  "arg"
  "classvar"
  "const"
  "var"
] @keyword.storage.type

(return_statement
  "^" @keyword.control.return)

; Signs
[
  "!"
  "!="
  "!=="
  "!?"
  "#"
  "%"
  "&"
  "&&"
  "*"
  "**"
  "+"
  "++"
  "+/+"
  "-"
  "->"
  ".."
  "/"
  "<"
  "<<"
  "<="
  "<>"
  "="
  "=="
  "==="
  ">"
  ">="
  ">>"
  "?"
  "??"
  "@"
  "@@"
  "@|@"
  "|@|"
  "||"
] @operator

[
  ","
  "."
  ":"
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

(parameter_list
  "|" @punctuation.bracket)

(line_comment) @comment.line

(block_comment) @comment.block
