; From Helix (MPL-2.0).

(target
  (block) @function.inside) @function.around

(build_arg
  value: (_) @parameter.inside) @parameter.around

(string_array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
