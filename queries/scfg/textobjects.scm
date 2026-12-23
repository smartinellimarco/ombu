(directive
  (block) @class.inside) @class.around

(directive_params
  (word) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
