[
  (enum_decl)
  (rpc_decl)
  (type_decl)
  (union_decl)
] @class.around

[
  (enum_val_decl)
  (field_and_value)
  (field_decl)
] @entry.around

[
  (enum_val_decl
    enum_int_constant: (_) @entry.inside)
  (field_and_value
    field_value: (_) @entry.inside)
  (field_decl
    field_value: (_) @entry.inside)
]

(rpc_method) @function.around

[
  (comment)
  (documentation)
] @comment.inside

(comment)+ @comment.around

(documentation)+ @comment.around
