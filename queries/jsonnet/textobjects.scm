[
  (anonymous_function
    body: (_) @function.inside)
  (bind
    function: (_)
    body: (_) @function.inside)
  (field
    function: (_)
    (_) @function.inside
    .)
] @function.around

(args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(params
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(member
  (field
    (_) @entry.inside
    .)) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
