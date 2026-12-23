; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (comment)
  (generated_comment)
  (scissor)
] @comment.line

(title) @markup.heading

(branch) @string.special.symbol

(filepath) @string.special.path

(arrow) @punctuation.delimiter

(change
  kind: (new) @diff.plus)

(change
  kind: (deleted) @diff.minus)

(change
  kind: (modified) @diff.delta)

(change
  kind: [
    (renamed)
    (typechange)
  ] @diff.delta.moved)

(subject) @markup.heading

(subject
  (subject_prefix) @function)

(prefix
  (type) @keyword)

(prefix
  (scope) @variable.parameter)

(prefix
  [
    "("
    ")"
  ] @punctuation.bracket)

(prefix
  ":" @punctuation.delimiter)

(prefix
  "!" @punctuation.special)

(trailer
  (token) @variable.other.member)

(trailer
  (value) @string)

(breaking_change
  (token) @keyword)
