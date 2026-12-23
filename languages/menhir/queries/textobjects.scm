(old_rule
  (production_group)+ @class.inside) @class.around

(new_rule
  (expression) @class.inside) @class.around

(action
  (ocaml) @function.inside) @function.around

[
  (comment)
  (line_comment)
  (ocaml_comment)
] @comment.inside @comment.around
