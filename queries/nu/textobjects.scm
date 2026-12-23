; From Helix (MPL-2.0).

(decl_def
  body: (_) @function.inside) @function.around

(val_closure) @function.around

(parameter) @parameter.inside @parameter.around

(val_entry) @entry.inside @entry.around

(record_entry
  value: (_) @entry.inside) @entry.around

(match_arm
  expression: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
