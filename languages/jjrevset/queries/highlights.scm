; From Helix (MPL-2.0).

(identifier) @variable

(at_op) @variable.builtin

(function
  .
  (strict_identifier) @function)

(keyword_argument
  .
  (strict_identifier) @variable.parameter)

(string_pattern
  .
  (strict_identifier) @label)

[
  (raw_string_literal)
  (string_literal)
] @string

[
  (difference_op)
  (intersection_op)
  (negate_op)
  (union_op)
  ".."
  "::"
  "="
] @operator

"," @punctuation.delimiter

[
  "("
  ")"
] @punctuation.bracket
