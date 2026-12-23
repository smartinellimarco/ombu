(struct) @class.around

(struct_entry
  (_)
  .
  (_) @entry.inside) @entry.around

(map_entry
  (_)
  .
  (_) @entry.inside) @entry.around

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
