; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(section_name) @markup.heading

(key) @variable.other.member

; To the grammar a comment inside of a section is a key
((key) @comment.line
  (#match? @comment.line "^\\s*;"))

; Values
(value) @string

((value) @constant.numeric.integer
  (#match? @constant.numeric.integer "^\\s*-?(0[xX][0-9a-fA-F]+|[0-9]+)\\s*$"))

((value) @constant.numeric.float
  (#match? @constant.numeric.float "^\\s*-?[0-9]*[.][0-9]+\\s*$"))

; What an object lets others do, and `$NODEID+0x180`
((statement
  (key) @_key
  (value) @constant.builtin)
  (#match? @_key "^(?i)\\s*AccessType\\s*$")
  (#match? @constant.builtin "^(?i)\\s*(ro|wo|rw|rwr|rww|const)\\s*$"))

((value) @variable.builtin
  (#match? @variable.builtin "^(?i)\\s*[$]NODEID"))

"=" @operator

[
  "["
  "]"
] @punctuation.bracket
