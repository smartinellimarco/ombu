[
  (sdoc_composite_node)
  (sdoc_node
    (sdoc_node_opening)
    .
    (_)* @class.inside)
  (sdoc_section
    (section_body) @class.inside)
] @class.around

[
  (sdoc_node_field_generic
    field_name: (_)
    (_) @entry.inside)
  (sdoc_node_field_uid
    uid: (_) @entry.inside)
] @entry.around
