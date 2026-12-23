; From Helix (MPL-2.0).

(rule_set
  (block) @function.inside) @function.around

(keyframe_block
  (block) @function.inside) @function.around

(function_statement
  (block) @function.inside) @function.around

(mixin_statement
  (mixin_block) @function.inside) @function.around

(at_rule
  (block) @class.inside) @class.around

(container_statement
  (block) @class.inside) @class.around

(layer_statement
  (block) @class.inside) @class.around

(media_statement
  (block) @class.inside) @class.around

(scope_statement
  (block) @class.inside) @class.around

(supports_statement
  (block) @class.inside) @class.around

(declaration
  ":"
  (_)+ @entry.inside) @entry.around

(map_pair
  value: (_)+ @entry.inside) @entry.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

[
  (comment)
  (single_line_comment)
] @comment.inside

[
  (comment)
  (single_line_comment)
]+ @comment.around
