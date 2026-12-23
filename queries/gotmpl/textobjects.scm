(define_action
  body: _* @function.inside) @function.around

(block_action
  body: _* @function.inside) @function.around

(argument_list
  (_) @parameter.inside @parameter.around)

(comment) @comment.inside @comment.around
