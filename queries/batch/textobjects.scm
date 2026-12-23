; From Helix (MPL-2.0).

(argument_list
  (_) @parameter.inside @parameter.around)

(variable_assignment
  [
    (assignment_value)
    (quoted_assignment_value)
    (arithmetic_assignment)
  ] @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
