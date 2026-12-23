[
  (section)
  (transaction)
] @class.around

[
  (key_value)
  (posting)
] @entry.around

(key_value
  (value) @entry.inside)

(comment) @comment.inside

(comment)+ @comment.around
