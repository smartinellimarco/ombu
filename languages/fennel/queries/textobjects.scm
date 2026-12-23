(fn_form
  args: (_)
  .
  (docstring)?
  .
  (_) @function.inside) @function.around

(lambda_form
  args: (_)
  .
  (docstring)?
  .
  (_) @function.inside) @function.around

(macro_form
  args: (_)
  .
  (docstring)?
  .
  (_) @function.inside) @function.around

(hashfn_form
  item: (_) @function.inside) @function.around

(sequence_arguments
  (_) @parameter.inside @parameter.around)

(table_pair
  value: (_) @entry.inside) @entry.around

(sequence
  (_) @entry.inside @entry.around)

(case_pair
  rhs: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
