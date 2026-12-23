; From Helix (MPL-2.0).

[
  (constructor_decl)
  (function_decl)
  (predicate_decl)
] @function.around

[
  (forall_block
    body: (block) @class.inside)
  (collect_block
    body: (block) @class.inside)
  (named_block
    body: (block) @class.inside)
  (shape_literal
    body: (block) @class.inside)
] @class.around

[
  (style_assignment
    value: (_) @entry.inside)
  (style_typed_assignment
    value: (_) @entry.inside)
] @entry.around

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(vector
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
