(procedure
  body: (_) @function.inside) @function.around

(namespace
  (word_list
    (braced_word) @class.inside)) @class.around

(argument) @parameter.inside @parameter.around

(comment) @comment.inside

(comment)+ @comment.around
