; From Helix (MPL-2.0).

(message
  (message_body) @class.inside) @class.around

(enum
  (enum_body) @class.inside) @class.around

(service) @class.around

(rpc) @function.around

(rpc
  (message_or_enum_type) @parameter.inside @parameter.around)

[
  (enum_field)
  (field)
  (map_field)
  (oneof_field)
] @entry.inside @entry.around

(comment) @comment.inside

(comment)+ @comment.around
