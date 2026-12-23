[
  (structure_statement
    (shape_members) @class.inside)
  (union_statement
    (shape_members) @class.inside)
  (list_statement
    (shape_members) @class.inside)
  (map_statement
    (shape_members) @class.inside)
  (enum_statement
    (enum_members) @class.inside)
  (service_statement
    (node_object) @class.inside)
  (resource_statement
    (node_object) @class.inside)
] @class.around

(operation_statement
  (operation_body) @function.inside) @function.around

[
  (shape_member)
  (enum_member)
  (operation_member)
] @entry.around

(node_object_kvp
  (node_value) @entry.inside) @entry.around

(node_array
  (node_value) @entry.inside @entry.around)

(trait_body_value
  (trait_structure
    (trait_object_kvp) @parameter.inside @parameter.around))

(comment) @comment.inside

(comment)+ @comment.around

(documentation_comment) @comment.inside @comment.around
