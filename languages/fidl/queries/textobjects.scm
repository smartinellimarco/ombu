(layout_declaration
  (inline_layout
    (layout_body) @class.inside)) @class.around

[
  (protocol_declaration)
  (resource_declaration)
  (service_declaration)
] @class.around

[
  (protocol_event)
  (protocol_method)
] @function.around

[
  (ordinal_layout_member)
  (service_member)
  (struct_layout_member)
] @entry.around

(value_layout_member
  (_) @entry.inside
  .) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
