; From nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @type
  (#match? @type "^[A-Z][A-Za-z0-9_]*[a-z]"))

((identifier) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

((identifier) @variable.builtin
  (#any-of? @variable.builtin "base" "this" "vargv"))

; Types

(class_declaration
  (identifier) @type)

(class_declaration
  (global_variable
    (identifier) @type)
  .
  [
    "."
    "extends"
    "{"
    (attribute_declaration)
  ])

(enum_declaration
  "enum"
  .
  (identifier) @type)

(enum_declaration
  "{"
  (identifier) @type.enum.variant)

(function_declaration
  (identifier) @type
  .
  "::")

; Members and parameters

(deref_expression
  "."
  .
  (identifier) @variable.other.member)

(member_declaration
  (identifier) @variable.other.member
  .
  "=")

(table_slot
  (identifier) @variable.other.member
  .
  [
    ":"
    "="
  ])

(parameter
  .
  (identifier) @variable.parameter)

(_
  parent: [
    (deref_expression
      "."
      .
      (identifier) @type)
    (global_variable
      (identifier) @type)
    (identifier) @type
  ])

(const_declaration
  "const"
  .
  (identifier) @constant)

(attribute_declaration
  left: (identifier) @attribute)

; Functions

(function_declaration
  (identifier) @function
  .
  "(")

(function_declaration
  "::"
  (identifier) @function.method
  .
  "(")

(member_declaration
  (function_declaration
    (identifier) @function.method
    .
    "("))

(table_slot
  (function_declaration
    (identifier) @function.method
    .
    "("))

(member_declaration
  "constructor" @constructor)

(call_expression
  function: [
    (global_variable
      (identifier) @function)
    (identifier) @function
  ])

(call_expression
  function: (deref_expression
    "."
    .
    (identifier) @function.method))

((call_expression
  function: [
    (global_variable
      (identifier) @function.builtin)
    (identifier) @function.builtin
  ])
  (#any-of? @function.builtin "array"
    "assert" "callee" "collectgarbage" "compilestring" "enabledebuginfo" "error" "getconsttable"
    "getroottable" "getstackinfos" "newthread" "print" "printl" "resurrectunreachable" "setconsttable"
    "setdebughook" "seterrorhandler" "setroottable" "suspend" "type"))

((call_expression
  function: [
    (deref_expression
      "."
      .
      (identifier) @constructor)
    (global_variable
      (identifier) @constructor)
    (identifier) @constructor
  ])
  (#match? @constructor "^[A-Z][A-Za-z0-9_]*[a-z]")
  (#is-not? local))

"rawcall" @function.builtin

; Literals

[
  (string)
  (verbatim_string)
] @string

(char) @constant.character

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(bool) @constant.builtin.boolean

(null) @constant.builtin

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

((comment) @comment.block.documentation
  (#match? @comment.block.documentation "^/\\*\\*[^*/]"))

; Keywords

"extends" @keyword

[
  "class"
  "const"
  "enum"
  "local"
  "var"
] @keyword.storage.type

"static" @keyword.storage.modifier

"function" @keyword.function

[
  "clone"
  "delete"
  "in"
  "instanceof"
  "typeof"
] @keyword.operator

"resume" @keyword.control

[
  "return"
  "yield"
] @keyword.control.return

[
  "case"
  "default"
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "break"
  "continue"
  "do"
  "for"
  "foreach"
  "while"
] @keyword.control.repeat

(foreach_statement
  "in" @keyword.control.repeat)

[
  "catch"
  "throw"
  "try"
] @keyword.control.exception

; Signs

[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&&"
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "..."
  "/"
  "/="
  "<"
  "<-"
  "<<"
  "<="
  "<=>"
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>>"
  "?"
  "@"
  "^"
  "|"
  "||"
  "~"
] @operator

[
  ","
  "."
  ":"
  "::"
  ";"
] @punctuation.delimiter

(ternary_expression
  ":" @operator)

[
  "("
  ")"
  "/>"
  "</"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket
