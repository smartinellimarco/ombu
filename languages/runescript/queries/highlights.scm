; From nvim-treesitter (Apache-2.0).

(identifier) @variable

(parameter
  (local_variable
    name: (identifier) @variable.parameter))

(game_variable
  name: (identifier) @variable.other.member)

(constant_variable
  name: (identifier) @constant)

[
  "$"
  ".%"
] @punctuation.special

(constant_variable
  "^" @punctuation.special)

(game_variable
  "%" @punctuation.special)

; [proc,name]
(script
  trigger: (identifier) @keyword.function
  subject: (identifier) @function)

; The commands of the engine have no sign, and can go without brackets
(call
  callee: (identifier) @function.builtin)

(expression_statement
  (identifier) @function.builtin)

(call
  [
    "@"
    "~"
  ] @punctuation.special
  .
  callee: (identifier) @function)

[
  (parameter_type)
  (type)
] @type

; Words
(def_type_keyword) @keyword.storage.type

[
  "case"
  "default"
  "else"
  "if"
  (switch_type_keyword)
] @keyword.control.conditional

"while" @keyword.control.repeat

"return" @keyword.control.return

"calc" @function.builtin

; Values
((literal) @constant.numeric.integer
  (#match? @constant.numeric.integer "^0[xX]"))

((literal) @constant.character
  (#match? @constant.character "^'"))

((literal) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

(literal
  "null" @constant.builtin)

(integer_literal) @constant.numeric.integer

(coord_literal) @constant.numeric

(string_literal) @string

[
  (escape_sequence)
  (string_tag)
] @constant.character.escape

(string_interpolation) @none

; Signs
[
  "!"
  "&"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "="
  ">"
  ">="
  "|"
] @operator

(arithmetic
  "%" @operator)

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

(string_interpolation
  [
    "<"
    ">"
  ] @punctuation.special)

(call
  "*" @function.builtin)

(script
  "*" @function)

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))
