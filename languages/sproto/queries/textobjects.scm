[
  (nested_type_definition
    "{"
    _* @class.inside
    "}")
  (type_definition
    "{"
    _* @class.inside
    "}")
] @class.around

(protocol_definition
  "{"
  _* @function.inside
  "}") @function.around

(field_definition
  type: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
