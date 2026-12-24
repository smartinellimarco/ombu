; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; Names
(identifier) @variable

((identifier) @variable.builtin
  (#any-of? @variable.builtin "_ENV" "_G" "self"))

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

((identifier) @constant.builtin
  (#eq? @constant.builtin "_VERSION"))

(index
  key: (identifier) @variable.other.member)

(table_entry
  key: (identifier) @variable.other.member)

((index
  (identifier) @namespace
  .
  "."
  .
  key: (identifier))
  (#any-of? @namespace "coroutine" "debug" "io" "math" "os" "package" "string" "table" "utf8"))

(arg
  name: (identifier) @variable.parameter)

((arg
  name: (identifier) @variable.builtin)
  (#eq? @variable.builtin "self"))

(varargs
  "..." @variable.parameter)

(var
  attribute: (attribute) @attribute)

(label) @label

(goto
  (identifier) @label)

; Called
(function_call
  called_object: (identifier) @function)

((function_call
  called_object: (identifier) @function.builtin)
  (#any-of? @function.builtin "assert"
    "collectgarbage" "dofile" "error" "getmetatable" "ipairs" "load" "loadfile" "next" "pairs" "pcall"
    "print" "rawequal" "rawget" "rawlen" "rawset" "require" "select" "setmetatable" "tonumber" "tostring"
    "type" "warn" "xpcall"))

(function_call
  called_object: (index
    key: (identifier) @function))

((function_call
  called_object: (index
    (identifier) @_table
    .
    "."
    .
    key: (identifier) @function.builtin))
  (#any-of? @_table "coroutine" "debug" "io" "math" "os" "package" "string" "table" "utf8"))

(function_call
  called_object: (method_index
    key: (identifier) @function.method))

; Functions
[
  (function_statement
    name: (identifier) @function)
  (macroexp_statement
    name: (identifier) @function.macro)
  (macroexp_declaration
    name: (identifier) @function.macro)
]

(function_statement
  name: (table_function_name
    base: (identifier) @variable))

(function_statement
  name: (table_function_name
    entry: (identifier) @variable.other.member))

(function_statement
  name: (table_function_name
    entry: (identifier) @function
    .))

(function_statement
  name: (table_function_name
    method: (identifier) @function.method))

(table_entry
  key: (identifier) @function
  value: (anon_function))

(var_declaration
  declarators: (var_declarators
    .
    (var
      name: (identifier) @function)
    .)
  initializers: (expressions
    .
    (anon_function)
    .))

; Types
(simple_type
  name: (identifier) @type)

((simple_type
  name: (identifier) @type.builtin)
  (#any-of? @type.builtin "any" "boolean" "integer" "nil" "number" "string" "thread" "userdata"))

(type_index
  (identifier) @type)

(type_index
  (identifier) @namespace
  .
  (identifier))

; local type A = require("b").A
(type_index
  .
  (identifier) @function.builtin
  .
  (arguments))

[
  (enum_declaration
    name: (identifier) @type)
  (interface_declaration
    name: (identifier) @type)
  (record_declaration
    name: (identifier) @type)
  (type_declaration
    name: (identifier) @type)
  (typedef
    name: (identifier) @type)
]

(typearg
  name: (identifier) @type.parameter)

(field
  key: (identifier) @variable.other.member)

(field
  key: (identifier) @function
  type: (function_type))

(metamethod
  name: (identifier) @function.builtin)

(enum_body
  (string) @type.enum.variant)

; Keywords
[
  "global"
  "local"
] @keyword

[
  "enum"
  "interface"
  "record"
  "type"
] @keyword.storage.type

[
  "metamethod"
  (userdata)
] @keyword.storage.modifier

[
  "is"
  "where"
] @keyword

"macroexp" @keyword.function

[
  (anon_function
    "function" @keyword.function)
  (function_statement
    "function" @keyword.function)
  (function_type
    "function" @type.builtin)
]

"return" @keyword.control.return

"goto" @keyword.control

(break) @keyword.control.repeat

(do_statement
  [
    "do"
    "end"
  ] @keyword)

[
  "for"
  "in"
  "repeat"
  "until"
  "while"
] @keyword.control.repeat

[
  (for_body
    [
      "do"
      "end"
    ] @keyword.control.repeat)
  (while_body
    [
      "do"
      "end"
    ] @keyword.control.repeat)
]

[
  "else"
  "elseif"
  "if"
  "then"
] @keyword.control.conditional

(if_statement
  "end" @keyword.control.conditional)

[
  (function_body
    "end" @keyword.function)
  (macroexp_body
    "end" @keyword.function)
]

[
  (enum_body
    "end" @keyword.storage.type)
  (interface_body
    "end" @keyword.storage.type)
  (record_body
    "end" @keyword.storage.type)
]

; Signs
(op) @operator

((op) @keyword.operator
  (#any-of? @keyword.operator "and" "is" "not" "or"))

"as" @keyword.operator

[
  "="
  "|"
] @operator

(optional_marker) @operator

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

[
  (typeargs
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (var
    [
      "<"
      ">"
    ] @punctuation.bracket)
]

; Literals
(nil) @constant.builtin

(boolean) @constant.builtin.boolean

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "^[^xX]*[.eE]"))

(string) @string

(enum_body
  (string) @type.enum.variant)

(escape_sequence) @constant.character.escape

(format_specifier) @string.special

; Comments
(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^--(-[^-]|-$|\\s?@)"))

((comment) @comment.block
  (#match? @comment.block "^--\\[=*\\["))

(shebang_comment) @keyword.directive
