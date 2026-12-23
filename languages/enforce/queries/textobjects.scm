(decl_class
  body: (_) @class.inside) @class.around

(decl_enum
  body: (_) @class.inside) @class.around

(decl_method
  body: (_)? @function.inside) @function.around

(formal_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(actual_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(types
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_creation
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(enum_member) @entry.inside @entry.around

[
  (comment_block)
  (comment_line)
  (doc_block)
  (doc_line)
] @comment.inside

[
  (comment_block)
  (comment_line)
]+ @comment.around

[
  (doc_block)
  (doc_line)
]+ @comment.around
