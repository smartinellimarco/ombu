(lexer_entry
  (lexer_case)+ @class.inside) @class.around

(lexer_case
  (action
    (ocaml) @function.inside)) @function.around

(lexer_argument) @parameter.inside @parameter.around

(comment) @comment.inside @comment.around
