(format
  "%" @punctuation.special)

"%%" @constant.character.escape

(argument) @variable.parameter

(flags) @operator

[
  (precision)
  (width)
] @constant.numeric.integer

[
  (size)
  (type)
] @type

(set) @string.regexp
