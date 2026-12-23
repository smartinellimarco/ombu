; From Helix (MPL-2.0).

(rule_set
  (block) @function.inside) @function.around

(mixin_definition
  (block) @function.inside) @function.around

(keyframe_block
  (block) @function.inside) @function.around

(keyframes_statement
  (keyframe_block_list) @class.inside) @class.around

(media_statement
  (block) @class.inside) @class.around

(supports_statement
  (block) @class.inside) @class.around

(scope_statement
  (block) @class.inside) @class.around

(at_rule
  (block) @class.inside) @class.around

(declaration
  ":"
  (_)+ @entry.inside) @entry.around

(arguments
  ((_) @parameter.inside
    .
    [
      ","
      ";"
    ]? @parameter.around) @parameter.around)

(parameters
  ((_) @parameter.inside
    .
    [
      ","
      ";"
    ]? @parameter.around) @parameter.around)

[
  (comment)
  (js_comment)
] @comment.inside

[
  (comment)
  (js_comment)
]+ @comment.around
