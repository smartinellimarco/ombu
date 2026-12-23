(intent_def
  (intent_body) @function.inside) @function.around

(slot_def
  (slot_body) @function.inside) @function.around

(alias_def
  (alias_body) @function.inside) @function.around

(argument) @parameter.inside @parameter.around

(comment) @comment.inside @comment.around
