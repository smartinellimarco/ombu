; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (identifier)
  (macro)
] @variable

; A command is the name of what it does
(command_expression
  command: (identifier) @function.builtin)

(call_expression
  function: (identifier) @function.builtin)

((command_expression
  command: (identifier) @keyword.control.return)
  (#match? @keyword.control.return "(?i)^(end|enddo|return)$"))

((command_expression
  command: (identifier) @keyword.control.repeat)
  (#match? @keyword.control.repeat "(?i)^(break|cont|continue)$"))

((command_expression
  command: (identifier) @keyword.control
  (argument_list
    .
    (identifier)? @label))
  (#match? @keyword.control "(?i)^(do|goto|jumpto|on|globalon|run)$"))

((command_expression
  command: (identifier) @keyword.control)
  (#match? @keyword.control "(?i)^(do|run)$"))

(subroutine_call_expression
  command: (identifier) @keyword.control)

(subroutine_call_expression
  subroutine: (identifier) @function)

(subroutine_block
  command: (identifier) @keyword.function)

(subroutine_block
  subroutine: (identifier) @function)

(labeled_expression
  label: (identifier) @label)

(labeled_expression
  label: (identifier) @function
  (block))

(parameter_declaration
  command: (identifier) @keyword)

(parameter_declaration
  macro: (macro) @variable.parameter)

(macro_definition
  command: (identifier) @keyword.storage.type)

(if_block
  command: (identifier) @keyword.control.conditional)

(elif_block
  command: (identifier) @keyword.control.conditional)

(else_block
  command: (identifier) @keyword.control.conditional)

(while_block
  command: (identifier) @keyword.control.repeat)

(repeat_block
  command: (identifier) @keyword.control.repeat)

(option_expression
  "/" @constant.builtin)

(option_expression
  option: (identifier) @constant.builtin)

(format_expression
  "%" @constant.builtin)

(format_expression
  value: (identifier) @constant.builtin)

; Literals
[
  (bitmask)
  (integer)
  (hll_number_literal)
] @constant.numeric.integer

[
  (float)
  (frequency)
  (percentage)
  (time)
] @constant.numeric.float

(access_class) @type.builtin

(file_handle) @constant.numeric.integer

[
  (string)
  (hll_string_literal)
] @string

(string
  (macro) @variable)

[
  (character)
  (hll_char_literal)
] @constant.character

(hll_escape_sequence) @constant.character.escape

(path) @string.special.path

(symbol) @string.special.symbol

(comment) @comment.line

; What comes from the language of the program
(hll_field_identifier) @variable.other.member

(hll_type_identifier) @type

(hll_primitive_type) @type.builtin

(hll_type_qualifier) @keyword.storage.modifier

(hll_call_expression
  function: (identifier) @function)

(hll_call_expression
  function: (hll_field_expression
    field: (hll_field_identifier) @function.method))

[
  "const"
  "volatile"
] @keyword.storage.modifier

[
  "enum"
  "struct"
  "union"
] @keyword.storage.type

"sizeof" @keyword.operator

[
  "long"
  "short"
  "signed"
  "unsigned"
] @type.builtin

; Signs
[
  "!"
  "!="
  "%"
  "%="
  "&&"
  "&="
  "*"
  "*="
  "+"
  "++"
  "+="
  "-"
  "--"
  "-="
  "->"
  ".."
  "/"
  "/="
  "<"
  "<<"
  "<<="
  "<="
  "="
  "=="
  ">"
  ">="
  ">>"
  ">>="
  "^"
  "^="
  "^^"
  "|"
  "|="
  "||"
  "~"
] @operator

(binary_expression
  "&" @operator)

(hll_binary_expression
  "&" @operator)

(hll_pointer_expression
  "&" @operator)

(option_expression
  "/" @constant.builtin)

(format_expression
  "%" @constant.builtin)

(hll_conditional_expression
  [
    "?"
    ":"
  ] @operator)

[
  ","
  "."
  ":"
] @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(hll_conditional_expression
  ":" @operator)
