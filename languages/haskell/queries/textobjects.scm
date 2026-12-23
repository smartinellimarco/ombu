; From Helix (MPL-2.0).

(lambda
  expression: (_)? @function.inside) @function.around

(decl/function
  match: (_)? @function.inside) @function.around

(class
  declarations: (_)? @class.inside) @class.around

(instance
  declarations: (_)? @class.inside) @class.around

(data_type
  constructors: (_)? @class.inside) @class.around

(newtype
  constructor: (_) @class.inside) @class.around

(patterns
  (_) @parameter.inside @parameter.around)

(apply
  argument: (_) @parameter.inside @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(import_list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(exports
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(field) @entry.inside @entry.around

(alternative
  match: (_) @entry.inside) @entry.around

(data_constructor) @entry.inside @entry.around

[
  (comment)
  (haddock)
] @comment.inside

[
  (comment)
  (haddock)
]+ @comment.around
