(identifier) @variable

(define
  name: (identifier) @constant)

(label
  name: (identifier) @label)

; jmp x-- again
((instruction
  opcode: (opcode) @_opcode
  (identifier) @label)
  (#match? @_opcode "^[jJ]"))

(program
  name: (identifier) @namespace)

(opcode) @function.builtin

(register) @variable.builtin

(modifier) @keyword.storage.modifier

[
  "public"
  "side"
  "side_set"
  "sideset"
] @keyword

[
  (directive_name)
  "%"
  "%}"
] @keyword.directive

(option) @constant.builtin

(option_name) @variable.other.member

(language) @string.special

(number) @constant.numeric.integer

(float) @constant.numeric.float

[
  (raw_value)
  (string)
] @string

[
  "!"
  "!="
  "&"
  "*"
  "+"
  "-"
  "--"
  "/"
  "::"
  "<"
  "<<"
  "="
  ">>"
  "^"
  "|"
  "~"
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
] @punctuation.bracket

[
  ","
  ":"
] @punctuation.delimiter

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/[*]"))
