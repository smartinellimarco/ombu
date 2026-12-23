; From Helix (MPL-2.0).

(node
  children: (node_children) @class.inside) @class.around

(node_field
  (value) @parameter.inside) @parameter.around

(node_field
  (prop
    value: (value) @parameter.inside)) @parameter.around

(prop
  value: (_) @entry.inside) @entry.around

[
  (multi_line_comment)
  (single_line_comment)
] @comment.inside

(single_line_comment)+ @comment.around

(multi_line_comment) @comment.around
