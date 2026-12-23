; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

; upstream: https://github.com/tree-sitter/tree-sitter-regex/blob/b2ac15e27fce703d2f37a79ccd94a5c0cbe9720b/queries/highlights.scm

[
  "("
  ")"
  "(?"
  "(?:"
  "(?<"
  "(?P<"
  "(?P="
  ">"
  "["
  "]"
  "[:"
  ":]"
  "{"
  "}"
] @punctuation.bracket

[
  "!"
  "*"
  "+"
  "="
  "?"
  "|"
  (end_assertion)
  (lazy)
  (start_assertion)
] @operator

[
  (backreference_escape)
  (boundary_assertion)
  (character_class_escape)
  (control_escape)
  (control_letter_escape)
  (decimal_escape)
  (identity_escape)
  (non_boundary_assertion)
  (unicode_character_escape)
] @constant.character.escape

(group_name) @label

(count_quantifier
  [
    (decimal_digits) @constant.numeric.integer
    "," @punctuation.delimiter
  ])

; Inline flags: `(?i)` / `(?i-s:…)`.
(inline_flags_group
  "-"? @operator
  ":"? @punctuation.delimiter)
(flags) @constant.character

(character_class
  [
    "^" @operator
    (class_range "-" @operator)
  ])

[
  (any_character)
  (class_character)
  (posix_class_name)
  (unicode_property_name)
  (unicode_property_value)
] @constant.character

(group_name) @label
