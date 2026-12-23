; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (anchor_begin)
  (anchor_end)
  (one_or_more)
  (shortest_zero_or_more)
  (zero_or_more)
  (zero_or_one)
  "%f"
] @operator

(character) @string

(pattern
  (character
    "." @constant.character))

(set
  (character) @constant.character)

(negated_set
  (character) @constant.character)

(range
  (character) @constant.character)

(range
  "-" @operator)

(negated_set
  "^" @operator)

(class) @constant.character.escape

(balanced_match
  (character) @constant.character)

[
  "("
  ")"
  "["
  "]"
] @punctuation.bracket
