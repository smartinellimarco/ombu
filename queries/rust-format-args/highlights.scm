; From Helix (MPL-2.0).

(text) @string

(escaped) @constant.character.escape

(identifier) @variable

((identifier) @constant
  (#match? @constant "^[A-Z][A-Z_0-9]*$"))

(integer) @constant.numeric.integer

(number) @constant.numeric.integer

(number
  (parameter
    (argument
      (identifier) @variable)))

[
  (align)
  (fill)
  (sign)
  "#"
  "$"
] @operator

(type) @type

(colon) @punctuation.delimiter

[
  "{"
  "}"
] @punctuation.special
