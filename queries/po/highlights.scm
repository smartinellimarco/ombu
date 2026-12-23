; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

(reference
  (text) @string.special.path)

(flag
  (text) @keyword.directive)

[
  "msgctxt"
  "msgid"
  "msgid_plural"
  "msgstr"
  "msgstr_plural"
] @keyword

(string) @string

(escape_sequence) @constant.character.escape

(number) @constant.numeric.integer

[
  "["
  "]"
] @punctuation.bracket
