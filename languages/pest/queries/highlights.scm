; From Helix (MPL-2.0).

(identifier) @variable

(grammar_rule
  name: (identifier) @function)

(term
  (identifier) @function)

(node_tag) @label

; The rules every grammar has
((term
  (identifier) @constant.builtin)
  (#match? @constant.builtin
    "^(COMMENT|WHITESPACE|ANY|SOI|EOI|NEWLINE|ASCII(_[A-Z_]+)?|[A-Z]+(_[A-Z]+)+|LETTER|MARK|NUMBER|OTHER|PUNCTUATION|SEPARATOR|SYMBOL|HAN|HANGUL|HIRAGANA|KATAKANA|LATIN|GREEK|CYRILLIC|ALPHABETIC|LOWERCASE|UPPERCASE)$"))

((term
  (identifier) @function.builtin)
  (#any-of? @function.builtin "DROP" "PEEK" "PEEK_ALL" "POP" "POP_ALL"))

((grammar_rule
  name: (identifier) @constant.builtin)
  (#any-of? @constant.builtin "COMMENT" "WHITESPACE"))

[
  "PEEK"
  "PUSH"
  "PUSH_LITERAL"
] @function.builtin

; Literals
(string) @string

(character) @constant.character

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

; Signs
[
  "!"
  "&"
  "*"
  "+"
  ".."
  "="
  "?"
  "^"
  "|"
  "~"
] @operator

(modifier) @keyword.storage.modifier

"," @punctuation.delimiter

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
