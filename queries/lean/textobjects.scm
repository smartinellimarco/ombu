[
  (abbrev
    body: (_)+ @function.inside)
  (def
    body: (_)+ @function.inside)
  (theorem
    body: (_)+ @function.inside)
  (example
    body: (_)+ @function.inside)
  (fun
    body: (_) @function.inside)
] @function.around

[
  (inductive
    (ctor_alt)+ @class.inside)
  (instance
    (where_struct
      (struct_field)+ @class.inside))
  (structure
    (field)+ @class.inside)
] @class.around

([
  (explicit_binder)
  (implicit_binder)
  (instance_binder)
  (strict_implicit_binder)
] @parameter.inside @parameter.around)

(binders
  (identifier) @parameter.inside @parameter.around)

[
  (field
    default: (_) @entry.inside)
  (struct_field
    value: (_) @entry.inside)
  (match_alt
    body: (_) @entry.inside)
  (ctor_alt)
] @entry.around

(anon_ctor
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(array_lit
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(list_lit
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(line_comment) @comment.inside

(line_comment)+ @comment.around

(block_comment) @comment.inside @comment.around

[
  (doc_comment)
  (module_doc_comment)
] @comment.inside @comment.around
