; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

(pattern) @string.special.path

[
  (directory_separator)
  (directory_separator_escaped)
] @punctuation.delimiter

[
  (wildcard_char_single)
  (wildcard_chars)
  (wildcard_chars_allow_slash)
] @string.regexp

[
  (bracket_char_escaped)
  (pattern_char_escaped)
] @constant.character.escape

[
  (bracket_negation)
  (negation)
] @operator

(bracket_expr
  [
    "["
    "]"
  ] @punctuation.bracket)

(bracket_char) @constant.character

(bracket_range
  "-" @operator)

(bracket_char_class) @type
