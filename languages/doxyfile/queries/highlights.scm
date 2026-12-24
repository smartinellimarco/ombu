; From Helix (MPL-2.0).

(name) @variable.other.member

((name) @keyword.control.import
  (#match? @keyword.control.import "^@"))

[
  (string)
  (word)
] @string

(boolean) @constant.builtin.boolean

(number) @constant.numeric.integer

; ALIASES = "a{1}=b", PREDEFINED = A(x)=b, and the files of the others
(pair_name) @string.special.path

(option
  name: (name) @_name
  value: (value
    [
      (pair
        name: (pair_name) @function.macro)
      (string
        (pair
          name: (pair_name) @function.macro))
    ])
  (#eq? @_name "ALIASES"))

(option
  name: (name) @_name
  value: (value
    [
      (pair
        name: (pair_name) @constant.macro)
      (string
        (pair
          name: (pair_name) @constant.macro))
    ])
  (#eq? @_name "PREDEFINED"))

(parameters) @variable.parameter

(pair_value) @string

(reference) @variable

[
  (escape)
  (line_continuation)
] @constant.character.escape

[
  "+="
  ":="
  "="
] @operator

"," @punctuation.delimiter

(comment) @comment.line
