; From Helix (MPL-2.0).

(knot_block
  (knot
    function: _)
  .
  (_)* @function.inside) @function.around

(knot_block
  (knot
    !function)
  .
  (_)* @class.inside) @class.around

(stitch_block
  (stitch)
  .
  (_)* @class.inside) @class.around

(args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(params
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list_value_defs
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(list_values
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

[
  (global
    value: (_) @entry.inside)
  (list
    values: (_) @entry.inside)
] @entry.around

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
