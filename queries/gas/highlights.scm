; From Helix (MPL-2.0).

(symbol) @variable

(directive_name) @keyword.directive

(label) @label

[
  (instruction_name) @keyword.operator
  (instruction_prefix) @keyword.storage.modifier
]

((instruction
  (instruction_name) @_jump
  (symbol) @label)
  (#match? @_jump "^(b[a-z.]*|j[a-z]+|loop[a-z]*)$"))

((instruction
  (instruction_name) @_call
  (symbol) @function)
  (#match? @_call "^(bl|call[lqw]?|jal)$"))

((directive
  (directive_name) @_name
  (symbol) @label)
  (#any-of? @_name ".global" ".globl" ".hidden" ".local" ".size" ".type" ".weak"))

((directive
  (directive_name) @_name
  (symbol) @namespace)
  (#eq? @_name ".section"))

((directive
  (directive_name) @_name
  .
  (symbol) @function.macro)
  (#eq? @_name ".macro"))

(macro_var) @variable.parameter

(register) @variable.builtin

(operand_modifier) @attribute

(type) @type

(keyword) @keyword

; Literals
(string) @string

((directive
  (directive_name) @_name
  (string) @string.special.path)
  (#any-of? @_name ".file" ".incbin" ".include"))

(char) @constant.character

(number) @constant.numeric.integer

; Signs
(constant
  "$" @punctuation.special)

[
  "*"
  "+"
  "-"
  "/"
  "="
] @operator

[
  ","
  ":"
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))

((comment) @keyword.directive
  (#match? @keyword.directive "^#(define|elif|else|endif|if|ifdef|ifndef|include|undef)\\b"))
