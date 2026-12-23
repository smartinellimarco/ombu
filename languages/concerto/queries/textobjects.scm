; From Helix (MPL-2.0).

[
  (asset_declaration
    (class_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (concept_declaration
    (class_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (event_declaration
    (class_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (participant_declaration
    (class_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (transaction_declaration
    (class_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (enum_declaration
    (enum_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (map_declaration
    (map_body
      "{"
      .
      (_)* @class.inside
      "}"))
  (scalar_declaration)
] @class.around

[
  (boolean_field
    name: (_) @entry.inside)
  (datetime_field
    name: (_) @entry.inside)
  (double_field
    name: (_) @entry.inside)
  (integer_field
    name: (_) @entry.inside)
  (long_field
    name: (_) @entry.inside)
  (object_field
    name: (_) @entry.inside)
  (relationship_field
    name: (_) @entry.inside)
  (string_field
    name: (_) @entry.inside)
  (enum_property
    name: (_) @entry.inside)
] @entry.around

(decorator_arg_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around
