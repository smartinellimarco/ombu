; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(field
  name: (identifier) @variable.other.member)

(field_identifier) @variable.other.member

(variable) @variable

; Function calls

(function_call
  function: (identifier) @function)

(method_call
  method: (selector_expression
    field: (field_identifier) @function))

[
  "|"
  "="
  ":="
] @operator

((function_call
  function: (identifier) @function.builtin)
  (#any-of? @function.builtin
    "and" "call" "eq" "ge" "gt" "html" "index" "js" "le" "len" "lt" "ne" "not" "or" "print" "printf"
    "println" "slice" "urlquery"))

[
  "."
  ","
] @punctuation.delimiter

(dot) @variable.builtin

((variable) @variable.builtin
  (#eq? @variable.builtin "$"))

[
  "{{"
  "}}"
  "{{-"
  "-}}"
] @punctuation.special

[
  "("
  ")"
] @punctuation.bracket

; Actions

(if_action
  [
    "if"
    "else"
    "end"
  ] @keyword.control.conditional)

(range_action
  [
    "range"
    "else"
    "end"
  ] @keyword.control.repeat)

[
  (break_action)
  (continue_action)
] @keyword.control.repeat

(template_action
  "template" @keyword.control.import)

[
  "block"
  "define"
] @keyword.function

(block_action
  "end" @keyword.function)

(define_action
  "end" @keyword.function)

(with_action
  [
    "with"
    "else"
    "end"
  ] @keyword.control.conditional)

[
  (interpreted_string_literal)
  (raw_string_literal)
] @string

(rune_literal) @constant.character

(escape_sequence) @constant.character.escape

(int_literal) @constant.numeric.integer

(imaginary_literal) @constant.numeric.float

(float_literal) @constant.numeric.float

[
  (true)
  (false)
] @constant.builtin.boolean

(nil) @constant.builtin

(comment) @comment.block

[
  (define_action
    name: (_) @function)
  (block_action
    name: (_) @function)
  (template_action
    name: (_) @function)
]
