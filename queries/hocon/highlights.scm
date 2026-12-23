; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

[
  (multiline_string)
  (string)
  (unquoted_string)
] @string

(path) @variable.other.member

(path
  (string) @variable.other.member)

(substitution
  (path) @variable)

(unquoted_path
  "." @punctuation.delimiter)

(escape_sequence) @constant.character.escape

(number) @constant.numeric

(unit) @type

[
  (false)
  (true)
] @constant.builtin.boolean

(null) @constant.builtin

(comment) @comment.line

(include
  "include" @keyword.control.import)

(include
  [
    "classpath"
    "file"
    "required"
    "url"
  ] @function.builtin)

(value
  [
    "+="
    ":"
    "="
  ] @operator)

"," @punctuation.delimiter

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(substitution
  [
    "${"
    "${?"
    "}"
  ] @punctuation.special)
