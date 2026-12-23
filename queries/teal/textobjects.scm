[
  (anon_function
    body: (_) @function.inside)
  (function_statement
    body: (_) @function.inside)
  (macroexp_statement
    body: (_) @function.inside)
] @function.around

[
  (enum_declaration
    enum_body: (_) @class.inside)
  (interface_declaration
    interface_body: (_) @class.inside)
  (record_declaration
    record_body: (_) @class.inside)
] @class.around

(table_entry
  value: (_) @entry.inside) @entry.around

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(comment) @comment.inside

(comment)+ @comment.around
