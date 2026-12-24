; From Helix (MPL-2.0).

(option
  value: (_)? @entry.inside) @entry.around

(value
  (_) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
