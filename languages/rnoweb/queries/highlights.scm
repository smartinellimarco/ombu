(chunk
  [
    "<<"
    ">>="
    "@"
  ] @keyword.directive)

"\\Sexpr" @keyword.directive

(label) @label

(option_name) @variable.parameter

(engine) @string

(engine_name) @string.special

"=" @operator

"," @punctuation.delimiter

(inline
  [
    "{"
    "}"
  ] @punctuation.special)
