; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

(section_name) @markup.heading

((section_name) @keyword.control.import
  (#any-of? @keyword.control.import "include" "includeIf" "includeif"))

(subsection_name) @string.special

((section_header
  (section_name) @_name
  (subsection_name) @string.special.url)
  (#any-of? @_name "credential" "url"))

(section_header
  "\"" @string.special)

(variable
  (name) @variable.other.member)

(string) @string

((string) @string.special.path
  (#match? @string.special.path "^(~|\\.{0,2}/)"))

((variable
  (name) @_name
  value: (string) @string.special.url)
  (#any-of? @_name "insteadOf" "insteadof" "pushInsteadOf" "pushinsteadof" "url"))

(escape_sequence) @constant.character.escape

(integer) @constant.numeric.integer

[
  (false)
  (true)
] @constant.builtin.boolean

"=" @operator

"\\" @punctuation.special

[
  "["
  "]"
] @punctuation.bracket
