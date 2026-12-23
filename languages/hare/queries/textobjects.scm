; From Helix (MPL-2.0).

(function_declaration
  body: (_)? @function.inside) @function.around

((function_declaration
  (function_attribute) @_attribute
  body: (_)? @test.inside) @test.around
  (#eq? @_attribute "@test"))

(type_declaration
  (_) @class.inside
  .) @class.around

(function_declaration
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(call_expression
  "("
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

[
  (field)
  (enum_field)
] @entry.inside @entry.around

(field_assignment
  (_) @entry.inside
  .) @entry.around

(array_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple_literal
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(comment) @comment.inside

(comment)+ @comment.around
