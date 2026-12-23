(program
  (_) @function.inside @function.around
  (#not-kind-eq? @function.around "comment"))

(parameters
  (_) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
