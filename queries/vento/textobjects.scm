(function_block
  (function_tag_start)
  (_)* @function.inside
  (function_tag_end)) @function.around

[
  (for_block)
  (fragment_block)
  (if_block)
  (layout_block)
  (set_block)
  (slot_block)
] @entry.around

(parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment_tag) @comment.around
