; From Helix (MPL-2.0).

(class
  body: (_) @class.inside) @class.around

(trait
  body: (_) @class.inside) @class.around

(reopen_class
  body: (_) @class.inside) @class.around

(implement_trait
  body: (_) @class.inside) @class.around

(method
  body: (_)? @function.inside) @function.around

(external_function
  body: (_)? @function.inside) @function.around

(closure
  body: (_) @function.inside) @function.around

((method
  name: _ @_name
  body: (_) @test.inside) @test.around
  (#match? @_name "^test_"))

(arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_arguments
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(type_parameters
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(define_field) @entry.inside @entry.around

(define_case) @entry.inside @entry.around

(line_comment) @comment.inside

(line_comment)+ @comment.around
