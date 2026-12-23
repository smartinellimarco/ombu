(method_member
  (method_types) @function.inside) @function.around

(class_decl
  body: (_) @class.inside) @class.around

(module_decl
  body: (_) @class.inside) @class.around

(interface_decl
  body: (_) @class.inside) @class.around

(required_positionals
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(trailing_positionals
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(optional_positionals
  ("?" @parameter.around
    .
    (parameter) @parameter.inside @parameter.around
    .
    ","? @parameter.around))

(rest_positional) @parameter.inside @parameter.around

(splat_keyword) @parameter.inside @parameter.around

(required_keywords
  ((keyword) @parameter.inside @parameter.around
    .
    ":"
    .
    (type) @parameter.inside @parameter.around
    .
    ","? @parameter.around))

(optional_keywords
  ("?" @parameter.around
    .
    (keyword) @parameter.inside
    .
    ":"
    .
    (type) @parameter.inside @parameter.around
    .
    ","? @parameter.around))

(tuple_type
  ((type) @entry.inside
    .
    ","? @entry.around) @entry.around)

(record_type
  ((record_key) @entry.around
    .
    ":"
    .
    (type) @entry.inside @entry.around
    .
    ","? @entry.around))

(comment) @comment.inside

(comment)+ @comment.around
