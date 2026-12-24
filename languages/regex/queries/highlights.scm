; From Helix (MPL-2.0).

[
  "!"
  "&&"
  "*"
  "+"
  "="
  "?"
  "|"
  (end_assertion)
  (start_assertion)
] @operator

(any_character) @constant.character

[
  (backreference_escape)
  (boundary_assertion)
  (character_class_escape)
  (control_escape)
  (control_letter_escape)
  (decimal_escape)
  (identity_escape)
  (posix_character_class)
  (unicode_character_escape)
] @constant.character.escape

[
  (class_character)
  (quoted_text)
  (unicode_property_name)
  (unicode_property_value)
] @constant.character

(character_class
  "^" @operator)

(class_range
  "-" @operator)

[
  "("
  "(?"
  "(?&"
  "(?'"
  "(?:"
  "(?<"
  "(?>"
  "(?P<"
  "(?P="
  "(?P>"
  "(?|"
  "(?~"
  ")"
  ">"
  "["
  "]"
] @punctuation.bracket

(count_quantifier
  [
    "{"
    "}"
  ] @punctuation.bracket)

(count_quantifier
  "," @punctuation.delimiter)

(decimal_digits) @constant.numeric.integer

(group_name) @label

(inline_flags_group
  [
    "-"
    ":"
  ] @operator)

(flags) @keyword.storage.modifier

(backtracking_verb) @keyword.directive

(comment) @comment
