; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(identifier) @variable

((identifier) @type
  (#match? @type "^[A-Z][a-zA-Z0-9_]*$"))

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

((identifier) @variable.builtin
  (#eq? @variable.builtin "_"))

; Types
[
  (builtin_type)
  "anyframe"
] @type.builtin

(parameter
  type: (identifier) @type)

(variable_declaration
  (identifier) @type
  "="
  [
    (enum_declaration)
    (error_set_declaration)
    (opaque_declaration)
    (struct_declaration)
    (union_declaration)
  ])

(error_type
  (identifier) @type.enum.variant)

(error_set_declaration
  (identifier) @type.enum.variant)

; Members and parameters
(container_field
  name: (identifier) @variable.other.member)

(enum_declaration
  (container_field
    type: (identifier) @type.enum.variant))

(enum_declaration
  (container_field
    name: (identifier) @type.enum.variant))

(field_expression
  member: (identifier) @variable.other.member)

((field_expression
  member: (identifier) @type)
  (#match? @type "^[A-Z][a-zA-Z0-9_]*$"))

((field_expression
  member: (identifier) @constant)
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(field_expression
  .
  "."
  .
  member: (identifier) @type.enum.variant)

(field_initializer
  .
  "."
  .
  (identifier) @variable.other.member)

(initializer_list
  (assignment_expression
    left: (field_expression
      .
      "."
      .
      member: (identifier) @variable.other.member)))

(parameter
  name: (identifier) @variable.parameter)

(payload
  (identifier) @variable.parameter)

(calling_convention
  (identifier) @constant.builtin)

; Functions
(function_declaration
  name: (identifier) @function)

(call_expression
  function: (identifier) @function)

(call_expression
  function: (field_expression
    member: (identifier) @function.method))

(builtin_identifier) @function.builtin

((builtin_identifier) @keyword.control.import
  (#any-of? @keyword.control.import "@cImport" "@cInclude" "@import"))

(block_label
  (identifier) @label)

(break_label
  (identifier) @label)

; Literals
[
  (multiline_string)
  (string)
] @string

(character) @constant.character

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(float) @constant.numeric.float

(boolean) @constant.builtin.boolean

[
  "null"
  "undefined"
] @constant.builtin

(comment) @comment.line

((comment) @comment.line.documentation
  (#match? @comment.line.documentation "^//[!/]"))

; Keywords
[
  "asm"
  "test"
] @keyword

[
  "const"
  "enum"
  "error"
  "opaque"
  "struct"
  "union"
  "var"
] @keyword.storage.type

[
  "addrspace"
  "align"
  "allowzero"
  "callconv"
  "comptime"
  "export"
  "extern"
  "inline"
  "linksection"
  "noalias"
  "noinline"
  "bitpack"
  "packed"
  "pub"
  "threadlocal"
  "volatile"
] @keyword.storage.modifier

"fn" @keyword.function

[
  "and"
  "or"
  "orelse"
] @keyword.operator

[
  "async"
  "await"
  "defer"
  "errdefer"
  "nosuspend"
  "resume"
  "suspend"
] @keyword.control

"return" @keyword.control.return

[
  "else"
  "if"
  "switch"
] @keyword.control.conditional

[
  "break"
  "continue"
  "for"
  "while"
] @keyword.control.repeat

(for_statement
  (else_clause
    "else" @keyword.control.repeat))

(while_statement
  (else_clause
    "else" @keyword.control.repeat))

[
  "catch"
  "try"
  "unreachable"
] @keyword.control.exception

"usingnamespace" @keyword.control.import

; Signs
[
  "!"
  "!="
  "%"
  "%="
  "&"
  "&="
  "*"
  "*%"
  "*%="
  "**"
  "*="
  "*|"
  "*|="
  "+"
  "+%"
  "+%="
  "++"
  "+="
  "+|"
  "+|="
  "-"
  "-%"
  "-%="
  "-="
  "-|"
  "-|="
  ".*"
  ".."
  "..."
  ".?"
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<<|"
  "<<|="
  "<="
  "="
  "=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  "?"
  "^"
  "^="
  "|"
  "||"
  "~"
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

(payload
  "|" @punctuation.bracket)
