(word) @string

(entry
  name: (word) @variable.other.member)

(dictionary
  name: (word) @namespace)

(string) @string

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

((number) @constant.numeric.float
  (#match? @constant.numeric.float "[.eE]"))

(unit) @type.builtin

(variable) @variable

((word) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "no" "off" "on" "true" "yes"))

((word) @constant.builtin
  (#any-of? @constant.builtin "none" "nonuniform" "uniform"))

((word) @type
  (#match? @type "^List<"))

; type fixedValue;
(entry
  name: (word) @_name
  value: (word) @type
  (#eq? @_name "type"))

; div(phi,U) Gauss linear;
(entry
  name: (word) @function
  (#match? @function "[(]"))

(call_directive
  function: (word) @function)

(named_argument
  name: (word) @variable.parameter)

(directive_name) @keyword.directive

(directive
  name: (directive_name) @keyword.control.import
  argument: (string) @string.special.path
  (#match? @keyword.control.import "^#include"))

(call_directive
  name: (directive_name) @keyword.control.import)

(conditional
  (directive_name) @keyword.control.conditional)

[
  "#{"
  "#}"
] @punctuation.special

[
  "="
  (operator)
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

";" @punctuation.delimiter

(comment) @comment.block

((comment) @comment.line
  (#match? @comment.line "^//"))
