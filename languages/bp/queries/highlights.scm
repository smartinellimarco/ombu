; From nvim-treesitter (Apache-2.0).

(identifier) @variable

(module
  type: (identifier) @type)

(property
  field: (identifier) @variable.other.member)

; select(soong_config_variable("acme", "board"), { … })
(condition
  name: (identifier) @function.builtin)

(select_expression
  "select" @keyword.control.conditional)

(default) @keyword.control.conditional

(any) @variable.builtin

(unset) @constant.builtin

(boolean_literal) @constant.builtin.boolean

(integer_literal) @constant.numeric.integer

[
  (interpreted_string_literal)
  (raw_string_literal)
] @string

(escape_sequence) @constant.character.escape

(comment) @comment.line

((comment) @comment.block
  (#match? @comment.block "^/\\*"))

(operator) @operator

(property
  "=" @operator)

[
  ","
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
