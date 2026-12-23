(anon_fun_expr
  body: (_) @function.inside) @function.around

(value_declaration
  body: (expr_body
    (anon_fun_expr
      body: (_) @function.inside))) @function.around

(nominal_type_def) @class.around

(nominal_type_def
  (nominal_methods
    (_)+ @class.inside))

(alias_type_def
  body: (_) @class.inside) @class.around

(opaque_type_def
  (double_colon)
  .
  (_) @class.inside) @class.around

(argument_patterns
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(function_call_pnc_expr
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(apply_expr
  args: (_) @parameter.inside @parameter.around)

(function_type
  param: (_) @parameter.inside @parameter.around)

(list_expr
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(record_expr
  ((record_field_expr
    (expr_body) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(record_type
  ((record_field_type
    ":"
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

[
  (doc_comment)
  (line_comment)
] @comment.inside

(line_comment)+ @comment.around

(doc_comment)+ @comment.around

(expect
  body: (_) @test.inside) @test.around
