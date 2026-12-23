; From Helix (MPL-2.0).

; Values
[
  (bare_scalar)
  (heredoc)
  (quoted_scalar)
  (raw_scalar)
] @string

((bare_scalar) @constant.numeric
  (#match? @constant.numeric "^[-+]?[0-9][0-9_]*([.][0-9]+)?$"))

((bare_scalar) @constant.builtin.boolean
  (#any-of? @constant.builtin.boolean "false" "true"))

(escape_sequence) @constant.character.escape

(heredoc_lang) @label

(unit) @constant.builtin

(tag) @type

; Keys
(entry
  key: (expr
    payload: (scalar
      (_) @variable.other.member)))

(entry
  key: (expr
    tag: (tag) @attribute))

(attribute
  key: (_) @variable.other.member)

(attribute
  ">" @operator)

[
  "("
  ")"
  "{"
  "}"
] @punctuation.bracket

"," @punctuation.delimiter

(line_comment) @comment.line

(doc_comment) @comment.line.documentation
