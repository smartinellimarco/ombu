; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(comment) @comment.line

[
  (pattern)
  (quoted_pattern)
] @string.special.path

(dir_sep) @punctuation.delimiter

(pattern_negation) @operator

(wildcard) @string.regexp

(range_notation) @string.regexp

(range_notation
  [
    "["
    "]"
  ] @punctuation.bracket)

[
  (range_negation)
  "-"
] @operator

(character_class) @type

[
  (ansi_c_escape)
  (escaped_char)
  (redundant_escape)
] @constant.character.escape

(attribute
  (attr_name) @variable.other.member)

(attribute
  (builtin_attr) @variable.builtin)

[
  (attr_reset)
  (attr_set)
  (attr_unset)
] @operator

(boolean_value) @constant.builtin.boolean

(string_value) @string

(macro_tag) @keyword.directive

(macro_def
  macro_name: (_) @function.macro)
