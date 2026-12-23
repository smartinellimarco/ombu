; From Helix (MPL-2.0).

[
  (comment_tag)
  (line_comment)
] @comment.line

[
  "%"
  "%="
  "%=="
  "<%"
  "<%="
  "<%=="
  (tag_close)
] @punctuation.special

[
  (escaped_open_tag)
  (line_escaped_percent
    "%%")
] @constant.character.escape
