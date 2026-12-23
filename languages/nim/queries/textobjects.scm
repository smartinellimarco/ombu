; From Helix (MPL-2.0).

(converter_declaration
  body: (_)? @function.inside) @function.around

(func_declaration
  body: (_)? @function.inside) @function.around

(iterator_declaration
  body: (_)? @function.inside) @function.around

(proc_declaration
  body: (_)? @function.inside) @function.around

(method_declaration
  body: (_)? @function.inside) @function.around

(template_declaration
  body: (_)? @function.inside) @function.around

(macro_declaration
  body: (_)? @function.inside) @function.around

(proc_expression
  body: (_)? @function.inside) @function.around

(func_expression
  body: (_)? @function.inside) @function.around

(iterator_expression
  body: (_)? @function.inside) @function.around

(do_block
  body: (_)? @function.inside) @function.around

(type_declaration
  (_)
  (_) @class.inside) @class.around

((call
  function: (identifier) @_name
  (argument_list
    (statement_list) @test.inside)) @test.around
  (#eq? @_name "test"))

(parameter_declaration_list
  ((_) @parameter.inside
    .
    [
      ","
      ";"
    ]? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(generic_parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_construction
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(curly_construction
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(tuple_construction
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(field_declaration) @entry.inside @entry.around

(enum_field_declaration) @entry.inside @entry.around

[
  (block_comment)
  (block_documentation_comment)
  (comment)
  (documentation_comment)
] @comment.inside

[
  (comment)
  (documentation_comment)
]+ @comment.around

[
  (block_comment)
  (block_documentation_comment)
] @comment.around
