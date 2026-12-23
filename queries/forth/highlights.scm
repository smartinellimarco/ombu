; From Helix (MPL-2.0).

(word) @function

; : name … ;
[
  (end_definition)
  (start_definition)
] @keyword.function

; What the language has
[
  (core)
  (io)
] @function.builtin

((core) @keyword.storage.type
  (#match? @keyword.storage.type "(?i)^(2constant|2variable|constant|create|does>|fconstant|fvariable|value|variable)$"
))

; variable x
((builtin
  (core) @_core)
  .
  (word) @variable
  (#match? @_core "(?i)^(2constant|2variable|constant|create|fconstant|fvariable|value|variable)$"))

(operator) @operator

((operator) @function.builtin
  (#match? @function.builtin "^[A-Za-z?]*[A-Za-z]"))

(control_flow) @keyword.control

((control_flow) @keyword.control.conditional
  (#match? @keyword.control.conditional "(?i)^(case|else|endcase|endif|endof|if|of|then)$"))

((control_flow) @keyword.control.repeat
  (#match? @keyword.control.repeat "(?i)^([+]loop|again|begin|do|[?]do|leave|loop|repeat|unloop|until|while)$"
))

((control_flow) @keyword.control.return
  (#match? @keyword.control.return "(?i)^exit$"))

; Literals
(string) @string

(character_literal) @constant.character

[
  (binary_number)
  (decimal_number)
  (double_cell_number)
  (hex_number)
  (octal_number)
] @constant.numeric.integer

(float_number) @constant.numeric.float

(line_comment) @comment.line

(block_comment) @comment.block

(stack_effect) @comment.block.documentation
