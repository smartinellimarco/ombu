; From Helix (MPL-2.0).

(identifier) @variable

(rule_name
  (identifier) @function)

; Macros
(macro_name
  .
  (identifier) @function.macro)

(macro_name
  "["
  (identifier) @variable.parameter)

(generic
  .
  (identifier) @function.macro)

(macro_arg) @variable.parameter

; What a rule says
(string) @string

(string
  "i" @keyword.storage.modifier)

(charset) @string.regexp

(token) @constant

(quantifier) @operator

(wildcard) @variable.builtin

((symbol
  (identifier) @constant.builtin)
  (#eq? @constant.builtin "null"))

; Directives
(directive_name) @keyword.directive

((directive
  (directive_name) @keyword.control.import)
  (#any-of? @keyword.control.import "@builtin" "@include"))

(directive_value
  (string) @string.special.path)

(directive_value
  (identifier) @constant)

[
  (ifdef_else)
  (ifdef_endif)
  (ifdef_start)
] @keyword.directive

; Signs
[
  "%}"
  "@{%"
  "{%"
] @punctuation.special

[
  "->"
  "|"
] @operator

"," @punctuation.delimiter

[
  "("
  ")"
  "<"
  ">"
  "["
  "]"
] @punctuation.bracket

(comment) @comment.line
