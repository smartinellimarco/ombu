; From Helix (MPL-2.0).

(identifier) @variable

((identifier) @constructor
  (#match? @constructor "^_?[A-Z]"))

; Types
(entity
  name: (identifier) @type)

((nominal_type
  name: (identifier) @type.builtin)
  (#any-of? @type.builtin "Bool"
    "F32" "F64" "I128" "I16" "I32" "I64" "I8" "ILong" "ISize" "None" "String" "U128" "U16" "U32" "U64" "U8"
    "ULong" "USize"))

(typeparam
  name: (identifier) @type.parameter)

((identifier) @constant.builtin
  (#eq? @constant.builtin "None"))

(nominal_type
  name: (identifier) @type)

; Functions
(constructor
  name: (identifier) @constructor)

[
  (behavior
    name: (identifier) @function.method)
  (method
    name: (identifier) @function.method)
  (chain
    function: (identifier) @function.method)
  (partial_application
    function: (identifier) @function.method)
]

(call
  callee: (identifier) @function)

((call
  callee: (identifier) @constructor)
  (#match? @constructor "^_?[A-Z]"))

(call
  callee: (field_access
    field: (identifier) @function.method))

[
  (ffi_call
    name: (_) @function)
  (use_ffi
    name: (_) @function)
]

; Members and parameters
[
  (field
    name: (identifier) @variable.other.member)
  (field_access
    field: (identifier) @variable.other.member)
]

(call
  callee: (field_access
    field: (identifier) @function.method))

[
  (lambdaparam
    name: (identifier) @variable.parameter)
  (named_arg
    name: (identifier) @variable.parameter)
  (param
    name: (identifier) @variable.parameter)
]

(this) @variable.builtin

(annotations
  (identifier) @attribute)

; Literals, and the strings that document
(string) @string

[
  (behavior
    docstring: (string) @comment.block.documentation)
  (constructor
    docstring: (string) @comment.block.documentation)
  (entity
    docstring: (string) @comment.block.documentation)
  (field
    docstring: (string) @comment.block.documentation)
  (method
    docstring: (string) @comment.block.documentation)
  (source_file
    docstring: (string) @comment.block.documentation)
]

((block
  .
  (string) @comment.block.documentation)
  (#match? @comment.block.documentation "^\"\"\"")
  (#has-parent? @comment.block.documentation "block"))

(use
  specifier: (string) @string.special.path)

(character) @constant.character

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(bool) @constant.builtin.boolean

; Keywords
[
  (entity_type)
  "embed"
  "let"
  "object"
  "var"
] @keyword.storage.type

[
  (cap)
  (gencap)
] @keyword.storage.modifier

[
  "be"
  "fun"
  "new"
] @keyword.function

"use" @keyword.control.import

[
  "else"
  "elseif"
  "if"
  "ifdef"
  "iftype"
  "match"
  "then"
] @keyword.control.conditional

(match
  "end" @keyword.control.conditional)

[
  "do"
  "for"
  "in"
  "repeat"
  "until"
  "while"
] @keyword.control.repeat

[
  (for
    "end" @keyword.control.repeat)
  (repeat
    "end" @keyword.control.repeat)
  (while
    "end" @keyword.control.repeat)
]

[
  "break"
  "continue"
] @keyword.control.repeat

[
  "compile_error"
  "compile_intrinsic"
  "error"
] @keyword.control.exception

"try" @keyword.control.exception

(try_block
  [
    "else"
    "end"
    "then"
  ] @keyword.control.exception)

[
  (if
    "end" @keyword.control.conditional)
  (ifdef
    "end" @keyword.control.conditional)
  (iftype
    "end" @keyword.control.conditional)
]

(return
  "return" @keyword.control.return)

[
  "consume"
  "recover"
  "where"
  "with"
] @keyword

[
  (object
    "end" @keyword.storage.type)
  (recover
    "end" @keyword)
  (with
    "end" @keyword)
]

[
  "addressof"
  "and"
  "as"
  "digestof"
  "is"
  "isnt"
  "not"
  "or"
  "xor"
] @keyword.operator

(location) @variable.builtin

; Signs
[
  (aliased)
  (ephemeral)
  "!="
  "!=~"
  "%"
  "%%"
  "%%~"
  "%~"
  "&"
  "*"
  "*~"
  "+"
  "+~"
  "-"
  "->"
  "-~"
  "..."
  "/"
  "/~"
  "<"
  "<:"
  "<<"
  "<<~"
  "<="
  "<=~"
  "<~"
  "="
  "=="
  "==~"
  "=>"
  ">"
  ">="
  ">=~"
  ">>"
  ">>~"
  ">~"
  "|"
  "~"
  (partial)
] @operator

[
  ","
  "."
  ".>"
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
  "@{"
] @punctuation.bracket

[
  "@"
  "\\"
] @punctuation.special

(line_comment) @comment.line

(block_comment) @comment.block
