(clause_term) @function.around

((clause_term
  (operator_notation
    (binary_operator) @_neck
    .
    (_) @function.inside)) @function.around
  (#any-of? @_neck "-->" ":-" "=>"))

((arg_list
  (_) @parameter.inside @parameter.around
  .
  (arg_list_separator)? @parameter.around)
  (#not-kind-eq? @parameter.inside "arg_list_separator"))

((list_notation
  (_) @entry.inside @entry.around
  .
  (list_notation_separator)? @entry.around)
  (#not-kind-eq? @entry.inside "close_list" "list_notation_separator" "open_list"))

(comment) @comment.inside

(comment)+ @comment.around
