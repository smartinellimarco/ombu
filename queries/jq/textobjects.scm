; From Helix (MPL-2.0).

(funcdef
  (query) @function.inside) @function.around

(funcdefargs
  [
    (identifier)
    (variable)
  ] @parameter.inside @parameter.around)

(objectkeyval
  (_)
  (objectval) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
