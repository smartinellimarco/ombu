(identifier) @variable

(rule
  name: (identifier) @function)

; Macros
(rule
  name: (identifier) @function.macro
  (parameters))

(call
  name: (identifier) @function.macro)

(parameters
  (identifier) @variable.parameter)

(parameter) @variable.parameter

; What a rule says
(string) @string

(escape_sequence) @constant.character.escape

(flag) @keyword.storage.modifier

(character_class) @string.regexp

(token) @constant

(any_character) @variable.builtin

(null) @constant.builtin

(quantifier) @operator

; Directives
(directive_name) @keyword.directive

((directive_name) @keyword.control.import
  (#any-of? @keyword.control.import "@builtin" "@include"))

(directive
  value: (string) @string.special.path)

(directive
  value: (identifier) @constant)

(code_block
  "@" @punctuation.special)

[
  "%}"
  "{%"
] @punctuation.special

[
  "->"
  "=>"
  "|"
] @operator

"," @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket

(comment) @comment.line
