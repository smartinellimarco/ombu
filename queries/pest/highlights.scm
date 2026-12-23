; From Helix (MPL-2.0).

(identifier) @variable

(grammar_rule
  name: (identifier) @function)

(term
  (identifier) @function)

(node_tag
  "#" @label
  (identifier) @label)

; The rules every grammar has
(const) @constant.builtin

[
  (builtin)
  "PEEK"
  "POP"
  "PUSH"
] @function.builtin

; Literals
(string) @string

(character) @constant.character

; Signs
(modifier) @keyword.storage.modifier

[
  (infix_operator)
  (postfix_operator)
  (prefix_operator)
  ".."
  "="
  "^"
] @operator

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(line_comment) @comment.line

((line_comment) @comment.line.documentation
  (#match? @comment.line.documentation "^//[/!]"))

(block_comment) @comment.block
