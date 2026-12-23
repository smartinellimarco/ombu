; From Helix (MPL-2.0).

(entry
  value: (_) @entry.inside) @entry.around

(sequence
  (expr) @entry.inside @entry.around)

(attribute
  value: (_) @parameter.inside) @parameter.around

(line_comment) @comment.inside

(line_comment)+ @comment.around

(doc_comment) @comment.inside

(doc_comment)+ @comment.around
