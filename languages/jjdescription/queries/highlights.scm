; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (comment)
  (generated_comment)
] @comment.line

"JJ: ignore-rest" @keyword.directive

(subject) @markup.heading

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

(change_id) @constant

(filepath) @string.special.path

(generated_comment
  [
    "A"
    "C"
  ] @diff.plus)

(generated_comment
  "D" @diff.minus)

(generated_comment
  "M" @diff.delta)

(generated_comment
  "R" @diff.delta.moved)
