; From nvim-treesitter (Apache-2.0).

(rule_set) @fold
[
  (media_statement)
  (supports_statement)
  (keyframes_statement)
  (container_statement)
  (layer_statement)
  (scope_statement)
  (starting_style_statement)
  (view_transition_statement)
  (font_face_statement)
  (counter_style_statement)
  (position_try_statement)
  (font_palette_values_statement)
  (page_statement)
  (font_feature_values_statement)
  (property_statement)
  (at_root_statement)
  (at_rule)
] @fold
(margin_at_rule) @fold

(font_feature_value_block) @fold

(keyframe_block) @fold
[
  (if_statement)
  (each_statement)
  (for_statement)
  (while_statement)
] @fold
[
  (function_statement)
  (mixin_statement)
] @fold
(include_statement) @fold
[
  (comment)
  (single_line_comment)
]+ @fold
(sassdoc_block) @fold
(map_value) @fold
(import_statement)+ @fold

(use_statement)+ @fold

(forward_statement)+ @fold
