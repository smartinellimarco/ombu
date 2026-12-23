; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

; Conditions
[
  (binary_condition_identifier)
  (unary_condition_identifier)
] @keyword

((unary_condition_identifier) @keyword.control.conditional
  (#eq? @keyword.control.conditional "else"))

(binary_condition_expression
  (identifier) @string)

((binary_condition_expression
  (binary_condition_identifier) @_condition
  (identifier) @string.regexp)
  (#any-of? @_condition "ext" "match" "mime" "name" "path"))

((binary_condition_expression
  (binary_condition_identifier) @_condition
  (identifier) @function)
  (#eq? @_condition "has"))

((binary_condition_expression
  (binary_condition_identifier) @_condition
  (identifier) @variable)
  (#eq? @_condition "env"))

((binary_condition_expression
  (binary_condition_identifier) @_condition
  (identifier) @constant.numeric.integer)
  (#eq? @_condition "number"))

((binary_condition_expression
  (binary_condition_identifier) @_condition
  (identifier) @constant.builtin)
  (#eq? @_condition "flag"))

((binary_condition_expression
  (binary_condition_identifier) @_condition
  (identifier) @label)
  (#eq? @_condition "label"))

; Commands
(ask) @function.builtin

(word
  (string) @string)

; Signs
[
  (condition_negation)
  "="
] @operator

[
  ","
  ";"
] @punctuation.delimiter
