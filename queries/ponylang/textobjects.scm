; From Helix (MPL-2.0).

[
  (behavior
    body: (block)? @function.inside)
  (constructor
    body: (block)? @function.inside)
  (lambda
    body: (block)? @function.inside)
  (method
    body: (block)? @function.inside)
] @function.around

[
  (entity
    members: (members)? @class.inside)
  (object
    members: (members)? @class.inside)
] @class.around

(params
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(positional_args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(named_args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(typeargs
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(typeparams
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(lambda
  params: (lambdaparam) @parameter.inside @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(field) @entry.inside @entry.around

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
