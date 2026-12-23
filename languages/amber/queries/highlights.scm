; From Helix (MPL-2.0).

(variable) @variable

[
  (function_definition
    name: (variable) @function)
  (function_call
    name: (variable) @function)
]

(import_item
  (variable) @function)

(function_parameter_list_item
  name: (variable) @variable.parameter)

(main_block
  args: (variable) @variable.parameter)

[
  (status)
  (reference)
] @variable.builtin

(type_name_symbol) @type.builtin

; Literals
(string) @string

(import_statement
  path: (string) @string.special.path)

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

(number) @constant.numeric.float

(boolean) @constant.builtin.boolean

(null) @constant.builtin

; Commands
(command
  "$" @punctuation.special)

(command_option) @variable.parameter

(builtin) @function.builtin

(unop
  "len" @function.builtin)

; Keywords
[
  "const"
  "let"
] @keyword.storage.type

[
  "pub"
  (command_modifier)
] @keyword.storage.modifier

[
  "fun"
  "main"
  "test"
] @keyword.function

[
  "from"
  "import"
] @keyword.control.import

(import_item
  "as" @keyword.control.import)

[
  "else"
  "if"
  "then"
] @keyword.control.conditional

[
  "for"
  "loop"
  "while"
  (loop_control_flow)
] @keyword.control.repeat

(for_loop
  "in" @keyword.control.repeat)

[
  "fail"
  "return"
] @keyword.control.return

[
  "exited"
  "failed"
  "succeeded"
  "suppress"
] @keyword.control.exception

(handler_propagation) @keyword.control.exception

[
  "and"
  "nameof"
  "not"
  "or"
] @keyword.operator

(type_operation
  [
    "as"
    "is"
  ] @keyword.operator)

; Signs
[
  "!="
  "%"
  "%="
  "*"
  "*="
  "+"
  "+="
  "-"
  "-="
  ".."
  "..="
  "/"
  "/="
  "<"
  "<="
  "="
  "=="
  ">"
  ">="
] @operator

(function_definition
  "?" @operator)

[
  ","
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

(interpolation
  [
    "{"
    "}"
  ] @punctuation.special)

[
  (preprocessor_directive)
  (shebang)
] @keyword.directive

(comment) @comment.line

(doc_comment) @comment.line.documentation
