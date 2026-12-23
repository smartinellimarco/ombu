; From Helix (MPL-2.0).

(function_definition
  name: (_)
  option: (_)*
  [
    (begin_statement)
    (break)
    (command)
    (conditional_execution)
    (continue)
    (for_statement)
    (if_statement)
    (negated_statement)
    (pipe)
    (return)
    (switch_statement)
    (while_statement)
  ]+ @function.inside) @function.around

(command
  argument: (_) @parameter.inside @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
