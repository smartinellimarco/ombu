; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

; The grammar has no node for a word that can be in capitals: what is left of its parent is it.
(binary_expression) @keyword.operator

[
  (binary_grouping)
  (grouping)
] @keyword

(metric_name) @variable

(label_name) @variable.other.member

(function_name) @function.builtin

; Literals
((float_literal) @constant.numeric.float
  (#match? @constant.numeric.float "[.eEnN]"))

((float_literal) @constant.numeric.integer
  (#match? @constant.numeric.integer "^[+-]?([0-9]+|0[xX][0-9a-fA-F]+)$"))

[
  (label_value)
  (string_literal)
] @string

(label_matcher
  [
    "!~"
    "=~"
  ]
  (label_value) @string.regexp)

; Times
[
  (at)
  (offset)
  (range_selection)
  (subquery_range_selection)
] @constant.numeric.integer

"offset" @keyword

[
  "end()"
  "start()"
] @function.builtin

; Signs
[
  "!="
  "!~"
  "%"
  "*"
  "+"
  "-"
  "/"
  "<"
  "<="
  "="
  "=="
  "=~"
  ">"
  ">="
  "@"
  "^"
] @operator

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
