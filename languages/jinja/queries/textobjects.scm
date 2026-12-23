(macro_block
  (macro_statement)
  (_)+ @function.inside
  (endmacro_statement)) @function.around

(block_block
  (block_statement)
  (_)+ @class.inside
  (endblock_statement)) @class.around

(function_call
  ((arg) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list_literal
  (_) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
