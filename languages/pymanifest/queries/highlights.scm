; From nvim-treesitter (Apache-2.0).

(comment) @comment.line

(keyword) @keyword

(pattern) @string.special.path

(dir_sep) @punctuation.delimiter

(glob) @string.regexp

(char_sequence) @constant.character

(char_sequence
  [
    "["
    "]"
  ] @punctuation.bracket)

(char_sequence
  "!" @operator)

(char_range
  "-" @operator)

[
  (escaped_char)
  (linebreak)
] @constant.character.escape
