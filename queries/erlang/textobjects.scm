(function_clause
  body: (_) @function.inside) @function.around

(anonymous_fun
  (fun_clause
    body: (_) @function.inside)) @function.around

((function_clause
  name: (atom) @_name
  body: (_) @test.inside) @test.around
  (#match? @_name "_test_?$"))

(record_decl) @class.around

(expr_args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(var_args
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(list
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(record_field) @entry.inside @entry.around

(map_field
  value: (_) @entry.inside) @entry.around

(cr_clause
  body: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
