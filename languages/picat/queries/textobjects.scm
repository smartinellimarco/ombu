; From Helix (MPL-2.0).

[
  (function_rule
    goal: (_) @function.inside)
  (predicate_rule
    goal: (_) @function.inside)
  (nonbacktrackable_predicate_rule
    goal: (_) @function.inside)
  (action_rule)
  (function_fact)
  (predicate_fact)
] @function.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(list_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
