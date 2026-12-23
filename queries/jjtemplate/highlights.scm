; From Helix (MPL-2.0).

(identifier) @variable

(function
  .
  (identifier) @function)

(term
  "."
  (function
    .
    (identifier) @function.method))

((function
  .
  (identifier) @keyword.control.conditional)
  (#eq? @keyword.control.conditional "if"))

(formal_parameters
  (identifier) @variable.parameter)

[
  (raw_string_literal)
  (string_literal)
] @string

(integer_literal) @constant.numeric.integer

((identifier) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

[
  (infix_ops)
  (prefix_ops)
  "++"
] @operator

[
  ","
  "."
] @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket

(lambda
  "|" @punctuation.bracket)
