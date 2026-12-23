; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Names
(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "self" "_G" "_ENV"))

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

((identifier) @constant.builtin
  (#eq? @constant.builtin "_VERSION"))

((identifier) @namespace
  (#any-of? @namespace
    "coroutine" "debug" "io" "math" "os" "package" "string" "table" "utf8" "bit" "ffi" "jit"))

(parameters
  (identifier) @variable.parameter)

((parameters
  (identifier) @variable.builtin)
  (#eq? @variable.builtin "self"))

(vararg_expression) @variable.parameter

(attribute
  "<" @punctuation.bracket
  (identifier) @attribute
  ">" @punctuation.bracket)

(implicit_variable_declaration
  "*" @constant.builtin)

; Called
(function_call
  name: (identifier) @function)

((identifier) @function.builtin
  (#any-of? @function.builtin
    "assert" "collectgarbage" "dofile" "error" "getfenv" "getmetatable" "ipairs" "load" "loadfile"
    "loadstring" "module" "next" "pairs" "pcall" "print" "rawequal" "rawget" "rawlen" "rawset"
    "require" "select" "setfenv" "setmetatable" "tonumber" "tostring" "type" "unpack" "warn"
    "xpcall"))

; Fields
(field
  name: (identifier) @variable.other.member)

(dot_index_expression
  field: (identifier) @variable.other.member)

; Functions
(function_declaration
  name: [
    (identifier) @function
    (dot_index_expression
      field: (identifier) @function)
    (method_index_expression
      method: (identifier) @function.method)
  ])

(field
  name: (identifier) @function
  value: (function_definition))

(assignment_statement
  (variable_list
    .
    name: [
      (identifier) @function
      (dot_index_expression
        field: (identifier) @function)
    ])
  (expression_list
    .
    value: (function_definition)))

(assignment_statement
  (variable_list
    .
    (_)
    .
    name: [
      (identifier) @function
      (dot_index_expression
        field: (identifier) @function)
    ])
  (expression_list
    .
    (_)
    .
    value: (function_definition)))

(function_call
  name: [
    (dot_index_expression
      field: (identifier) @function)
    (method_index_expression
      method: (identifier) @function.method)
  ])

; Keywords
[
  "local"
  "global"
] @keyword

"goto" @keyword.control

"return" @keyword.control.return

[
  (break_statement)
  (continue_statement)
] @keyword.control.repeat

(do_statement
  [
    "do"
    "end"
  ] @keyword)

(for_statement
  [
    "for"
    "do"
    "end"
  ] @keyword.control.repeat)

(for_generic_clause
  "in" @keyword.control.repeat)

(while_statement
  [
    "while"
    "do"
    "end"
  ] @keyword.control.repeat)

(repeat_statement
  [
    "repeat"
    "until"
  ] @keyword.control.repeat)

(if_statement
  [
    "if"
    "then"
    "end"
  ] @keyword.control.conditional)

(elseif_statement
  [
    "elseif"
    "then"
  ] @keyword.control.conditional)

(else_statement
  "else" @keyword.control.conditional)

[
  (function_declaration
    [
      "function"
      "end"
    ] @keyword.function)
  (function_definition
    [
      "function"
      "end"
    ] @keyword.function)
]

; Operators and punctuation
(binary_expression
  operator: _ @operator)

(unary_expression
  operator: _ @operator)

[
  "%="
  "&&="
  "*="
  "+="
  "-="
  "..="
  "/="
  "="
  "^="
  "||="
] @operator

[
  "and"
  "not"
  "or"
] @keyword.operator

[
  ","
  "."
  ":"
  ";"
  "::"
  "?."
  "?:"
  "?"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

; Labels
(label_statement
  (identifier) @label)

(goto_statement
  (identifier) @label)

; Literals
(nil) @constant.builtin

[
  (false)
  (true)
] @constant.builtin.boolean

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^(0[xX].*[.pP]|[^xX]*[.eE])"))

(string) @string

(escape_sequence) @constant.character.escape

; Comments
(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^--(-[^-]|-$|\\s?@)"))

((comment) @comment.block
  (#match? @comment.block "^--\\[=*\\["))

(hash_bang_line) @keyword.directive
