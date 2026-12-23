; From Helix (MPL-2.0).

[
  (for_stmt
    body: (_)+ @entry.inside)
  (if_stmt
    body: (_)+ @entry.inside)
  (while_stmt
    body: (_)+ @entry.inside)
] @entry.around

(component_tag
  body: (_)? @class.inside) @class.around

(rust_block
  content: (_) @function.inside) @function.around

(component_tag_parameter) @parameter.around
