(interpolation
  [
    "{"
    "}"
  ] @punctuation.special) @none

[
  (escape_sequence)
  (escaped_brace)
] @constant.character.escape

; The rest of the expression is of Nim
(interpolation
  "=" @operator)

(format_specifier
  ":" @punctuation.delimiter)

(format_specifier
  "#" @operator)

(format_specifier
  "0" @operator)

[
  (align)
  (sign)
] @operator

[
  (precision)
  (width)
] @constant.numeric.integer

(type) @type

(custom) @string.special
