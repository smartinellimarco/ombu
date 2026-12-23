; From Helix (MPL-2.0).

(funcdef
  body: (_) @function.inside) @function.around

(funcdefargs
  [
    (identifier)
    (variable)
  ] @parameter.inside @parameter.around)

(objectkeyval
  (_)
  (objectval) @entry.inside) @entry.around

(args
  ((_) @parameter.inside
    .
    ";"? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
