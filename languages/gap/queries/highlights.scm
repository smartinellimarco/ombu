; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(tilde) @variable.builtin

; Functions
(assignment_statement
  left: (identifier) @function
  right: [
    (atomic_function)
    (function)
    (lambda)
  ])

(call
  function: (identifier) @function)

(call
  function: (identifier) @function.builtin
  (#any-of? @function.builtin
    "Assert" "Error" "ErrorNoReturn" "Info" "IsBound" "Print" "TryNextMethod" "Unbind"))

; What defines a name, as `DeclareOperation( "Size", ... )`
(call
  function: (identifier) @function.macro
  (#match? @function.macro "^(Declare[A-Z]\\w*|BindGlobal|Install[A-Z]\\w*|MakeReadOnlyGlobal|MakeReadWriteGlobal)$"))

(call
  function: (identifier) @function.macro
  arguments: (argument_list
    .
    argument: (identifier) @function)
  (#match? @function.macro "^Install"))

(parameters
  (identifier) @variable.parameter)

(qualified_parameters
  [
    (identifier) @variable.parameter
    (qualified_identifier
      (identifier) @variable.parameter)
  ])

(lambda_parameters
  (identifier) @variable.parameter)

; Records
(record_entry
  left: [
    (identifier)
    (integer)
  ] @variable.other.member)

(record_selector
  selector: [
    (identifier)
    (integer)
  ] @variable.other.member)

(component_selector
  selector: [
    (identifier)
    (integer)
  ] @variable.other.member)

(record_entry
  left: (identifier) @function.method
  right: [
    (atomic_function)
    (function)
    (lambda)
  ])

(call
  function: [
    (record_selector
      selector: (identifier) @function.method)
    (component_selector
      selector: (identifier) @function.method)
  ])

(assignment_statement
  left: [
    (record_selector
      selector: (identifier) @function.method)
    (component_selector
      selector: (identifier) @function.method)
  ]
  right: [
    (atomic_function)
    (function)
    (lambda)
  ])

; f( x : option := 1 )
(function_call_option
  [
    (identifier) @variable.parameter
    (record_entry
      left: (_) @variable.parameter)
  ])

; Literals
(bool) @constant.builtin.boolean

((bool) @constant.builtin
  (#eq? @constant.builtin "fail"))

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(string) @string

(char) @constant.character

(escape_sequence) @constant.character.escape

; ?Reference: Size
(help_statement
  "?" @keyword)

[
  (help_book)
  (help_topic)
] @string.special

(help_selector) @constant

; Keywords
[
  "end"
  "function"
] @keyword.function

"rec" @keyword.storage.type

[
  "atomic"
  "local"
  "readonly"
  "readwrite"
] @keyword.storage.modifier

[
  "and"
  "in"
  "mod"
  "not"
  "or"
] @keyword.operator

[
  "do"
  "for"
  "od"
  "repeat"
  "until"
  "while"
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

[
  "elif"
  "else"
  "fi"
  "if"
  "then"
] @keyword.control.conditional

[
  "return"
  (quit_statement)
] @keyword.control.return

[
  "*"
  "+"
  "-"
  "->"
  ".."
  "/"
  ":="
  "<"
  "<="
  "<>"
  "="
  ">"
  ">="
  "^"
  (ellipsis)
  (help_operator)
] @operator

[
  "!."
  ","
  "."
  ":"
  ";"
] @punctuation.delimiter

[
  "!["
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(comment) @comment.line

(pragma) @keyword.directive
