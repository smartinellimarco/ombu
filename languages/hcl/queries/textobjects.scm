; Merged from Helix (MPL-2.0) and nvim-treesitter (Apache-2.0).

(block
  (body)? @class.inside) @class.around

(function_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(attribute
  (expression) @entry.inside) @entry.around

(object_elem
  val: (_) @entry.inside) @entry.around

(tuple
  (expression) @entry.inside @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
