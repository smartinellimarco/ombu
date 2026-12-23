(pair
  value: (_) @entry.inside) @entry.around

(ipair
  value: (_) @entry.inside) @entry.around

(meta_pair
  value: (_) @entry.inside) @entry.around

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
