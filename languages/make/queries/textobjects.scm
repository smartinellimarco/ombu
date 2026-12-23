(rule
  (recipe)? @function.inside) @function.around

(define_directive
  value: (_)? @function.inside) @function.around

(conditional
  consequence: _* @class.inside) @class.around

(prerequisites
  (_) @parameter.inside @parameter.around)

(arguments
  argument: (_) @parameter.inside @parameter.around)

(variable_assignment
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
