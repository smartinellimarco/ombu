[
  (comment_tag)
  (line_comment)
] @comment.around

(comment_tag
  text: (_) @comment.inside)

(line_comment
  text: (_) @comment.inside)
