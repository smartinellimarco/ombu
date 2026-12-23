(axiom_stmt) @function.around

(provable_stmt
  (proof) @function.inside) @function.around

(block
  "${"
  .
  (_)* @class.inside
  "$}") @class.around

(comment) @comment.inside

(comment)+ @comment.around
