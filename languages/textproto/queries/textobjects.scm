; From Helix (MPL-2.0).

(message_field
  [
    (message_list)
    (message_value)
  ] @entry.inside) @entry.around

(scalar_field
  [
    (scalar_list)
    (scalar_value)
  ] @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
