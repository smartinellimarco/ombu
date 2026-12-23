; From nvim-treesitter (Apache-2.0).

(symbol) @variable

((symbol) @constant
  (#match? @constant "^[A-Z][A-Z0-9_]+$"))

(interpolated) @variable

[
  (address_register)
  (carg)
  (data_register)
  (float_register)
  (named_register)
  (narg)
  (reptn)
] @variable.builtin

(macro_arg) @variable.parameter

; What a line does
(instruction_mnemonic) @keyword.operator

(directive_mnemonic) @keyword.directive

(control_mnemonic) @keyword.directive

[
  (conditional
    (control_mnemonic) @keyword.control.conditional)
  (conditional_instruction
    (control_mnemonic) @keyword.control.conditional)
  (else_clause
    (control_mnemonic) @keyword.control.conditional)
  (else_if_clause
    (control_mnemonic) @keyword.control.conditional)
]

(repeat
  (control_mnemonic) @keyword.control.repeat)

[
  (include
    (directive_mnemonic) @keyword.control.import)
  (include_bin
    (directive_mnemonic) @keyword.control.import)
  (include_dir
    (directive_mnemonic) @keyword.control.import)
]

; move.w
(size) @type.builtin

; Names
(macro_definition
  name: (symbol) @function.macro)

(macro_call
  name: (symbol) @function.macro)

(call
  function: (symbol) @function)

(label
  name: [
    (interpolated)
    (symbol)
  ] @label)

(external_label
  name: [
    (interpolated)
    (symbol)
  ] @label)

(offset_definition
  name: (symbol) @constant)

(register_definition
  name: (symbol) @constant)

(register_list_definition
  name: (symbol) @constant)

(symbol_assignment
  name: (symbol) @constant)

(symbol_definition
  name: (symbol) @constant)

; jsr DrawStar
((instruction
  mnemonic: (instruction_mnemonic) @_jump
  operands: (operand_list
    .
    [
      (interpolated)
      (symbol)
    ] @label .))
  (#match? @_jump "^([jJ]?[bB]([cC][cCsS]|[eE][qQ]|[gG][eEtT]|[hH][iIsS]|[lL][eEoOsStT]|[mM][iI]|[nN][eE]|[pP][lL]|[rR][aA]|[vV][cCsS])|[jJ][mM][pP])$"))

((instruction
  mnemonic: (instruction_mnemonic) @_jump
  operands: (operand_list
    [
      (interpolated)
      (symbol)
    ] @label .))
  (#match? @_jump "^[dD][bB]"))

((instruction
  mnemonic: (instruction_mnemonic) @_call
  operands: (operand_list
    .
    (symbol) @function .))
  (#any-of? @_call "BSR" "JBSR" "JSR" "bsr" "jbsr" "jsr"))

; section code,code
(section
  name: [
    (string_literal)
    (symbol)
  ] @namespace)

(section
  type: (section_type) @type.builtin)

(memory_type) @type.builtin

(option) @constant.builtin

; Literals
(string_literal) @string

(string_literal
  (macro_arg) @variable.parameter)

(path) @string.special.path

[
  (binary_literal)
  (decimal_literal)
  (hexadecimal_literal)
  (octal_literal)
] @constant.numeric.integer

((decimal_literal) @constant.numeric.float
  (#match? @constant.numeric.float "[.]"))

(immediate_value
  "#" @punctuation.special)

[
  (operator)
  "="
] @operator

[
  ","
  "."
  "/"
  ":"
  "::"
] @punctuation.delimiter

[
  "("
  ")"
  ")+"
  ")."
  "["
  "]"
] @punctuation.bracket

(quoted_arg
  [
    "<"
    ">"
  ] @punctuation.bracket)

(register_range
  "-" @operator)

(comment) @comment.line

(rem
  (comment) @comment.block)
