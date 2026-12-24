; From Helix (MPL-2.0).

; Names
(name) @variable

(_
  field_name: (name) @variable.other.member)

((name) @variable.builtin
  (#any-of? @variable.builtin "_G" "game" "plugin" "script" "self" "shared" "workspace"))

((name) @constant
  (#match? @constant "^_*[A-Z][A-Z0-9_]+$"))

((name) @constant.builtin
  (#eq? @constant.builtin "_VERSION"))

((_
  table_name: (name) @namespace)
  (#any-of? @namespace "bit32"
    "buffer" "coroutine" "debug" "math" "os" "string" "table" "task" "utf8" "vector"))

(_
  parameter_name: (name) @variable.parameter)

((param
  parameter_name: (name) @variable.builtin)
  (#eq? @variable.builtin "self"))

(paramtypelist
  (name) @variable.parameter)

(vararg) @variable.parameter

(attribute) @attribute

; Called
(call_stmt
  invoked: (var
    variable_name: (name) @function))

((call_stmt
  invoked: (var
    variable_name: (name) @function.builtin))
  (#any-of? @function.builtin "assert"
    "collectgarbage" "delay" "elapsedTime" "error" "gcinfo" "getfenv" "getmetatable" "ipairs" "loadstring"
    "newproxy" "next" "pairs" "pcall" "print" "printidentity" "rawequal" "rawget" "rawlen" "rawset"
    "require" "select" "setfenv" "setmetatable" "settings" "spawn" "tick" "time" "tonumber" "tostring"
    "type" "typeof" "unpack" "version" "wait" "warn" "xpcall"))

(call_stmt
  invoked: (_
    (key
      field_name: (name) @function)
    .))

((call_stmt
  invoked: (var
    table_name: (name) @_table
    (key
      field_name: (name) @function.builtin)
    .))
  (#any-of? @_table "bit32" "buffer" "coroutine" "debug" "math" "os" "string" "table" "task" "utf8" "vector"))

(call_stmt
  method_name: (name) @function.method)

; Functions
[
  (local_fn_stmt
    function_name: (name) @function)
  (fn_stmt
    function_name: (name) @function)
  (type_fn_stmt
    function_name: (name) @function)
]

(fn_stmt
  (key
    field_name: (name) @function)
  .
  (paramlist)?)

(fn_stmt
  (key
    field_name: (name) @function)
  .
  (generic))

(fn_stmt
  method_name: (name) @function.method)

(field
  field_name: (name) @function
  value: (anon_fn))

(local_var_stmt
  (bindinglist
    .
    (binding
      variable_name: (name) @function)
    .)
  (explist
    .
    (anon_fn)
    .))

; Types
(type_stmt
  left: (name) @type)

(namedtype
  type_name: (name) @type)

((namedtype
  type_name: (name) @type.builtin)
  (#any-of? @type.builtin "any"
    "boolean" "buffer" "never" "nil" "number" "string" "thread" "unknown" "userdata" "vector"))

(_
  module_namespace: (name) @namespace)

(generic
  (name) @type.parameter)

[
  (_
    generic_type_name: (name) @type.parameter)
  (_
    generic_typepack_name: (name) @type.parameter)
]

(dyntype
  "typeof" @keyword.operator)

; Keywords
"local" @keyword

[
  (read)
  (write)
] @keyword.storage.modifier

"type" @keyword.storage.type

"export" @keyword.storage.modifier

"return" @keyword.control.return

(do_stmt
  [
    "do"
    "end"
  ] @keyword)

[
  (break_stmt)
  (continue_stmt)
] @keyword.control.repeat

(for_in_stmt
  [
    "for"
    "in"
    "do"
    "end"
  ] @keyword.control.repeat)

(for_range_stmt
  [
    "for"
    "do"
    "end"
  ] @keyword.control.repeat)

(while_stmt
  [
    "while"
    "do"
    "end"
  ] @keyword.control.repeat)

(repeat_stmt
  [
    "repeat"
    "until"
  ] @keyword.control.repeat)

(if_stmt
  [
    "if"
    "then"
    "end"
  ] @keyword.control.conditional)

(elseif_clause
  [
    "elseif"
    "then"
  ] @keyword.control.conditional)

(else_clause
  "else" @keyword.control.conditional)

(ifexp
  [
    "if"
    "then"
    "elseif"
    "else"
  ] @keyword.control.conditional)

[
  (anon_fn
    [
      "function"
      "end"
    ] @keyword.function)
  (fn_stmt
    [
      "function"
      "end"
    ] @keyword.function)
  (local_fn_stmt
    [
      "function"
      "end"
    ] @keyword.function)
  (type_fn_stmt
    [
      "function"
      "end"
    ] @keyword.function)
]

[
  "and"
  "not"
  "or"
] @keyword.operator

; Signs
[
  "#"
  "%"
  "&"
  "*"
  "+"
  "-"
  "->"
  ".."
  "/"
  "//"
  "::"
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
  (option)
  "^"
  "|"
  "~="
] @operator

(_
  assign_symbol: _ @operator)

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

[
  (genpack
    "..." @operator)
  (variadic
    "..." @operator)
]

[
  (anon_fn
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (fn_stmt
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (fntype
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (local_fn_stmt
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (namedtype
    [
      "<"
      ">"
    ] @punctuation.bracket)
  (type_stmt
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
  (#match? @constant.numeric.float "^[^xXbB]*[.eE]"))

[
  (interp_content)
  (interp_end)
  (interp_start)
  (string)
] @string

[
  (dec_byte_escape)
  (hex_byte_escape)
  (simple_escape)
  (unicode_escape)
] @constant.character.escape

[
  (interp_brace_close)
  (interp_brace_open)
] @punctuation.special

; Comments
(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^--(-[^-]|-$|\\s?@)"))

((comment) @comment.block
  (#match? @comment.block "^--\\[=*\\["))

; --!strict
((comment) @keyword.directive
  (#match? @keyword.directive "^--!(native|nocheck|nolint|nonstrict|optimize|strict)\\b"))
