; From Helix (MPL-2.0).

[
  (anonymous_capturing_group)
  (character_class)
  (conditional_group)
  (count_quantifier)
  (inline_flags_group)
  (lookaround_assertion)
  (named_capturing_group)
  (named_group_backreference)
  (non_capturing_group)
  (pattern)
  (subroutine_call)
] @rainbow.scope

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
  "["
  "]"
] @rainbow.bracket

(count_quantifier
  [
    "{"
    "}"
  ] @rainbow.bracket)
