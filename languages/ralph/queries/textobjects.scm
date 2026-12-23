(function_declaration
  body: (block)? @function.inside) @function.around

(contract_declaration
  body: (contract_body) @class.inside) @class.around

(asset_script_declaration
  body: (contract_body) @class.inside) @class.around

(interface_declaration
  body: (interface_body) @class.inside) @class.around

(script_declaration
  body: (script_body) @class.inside) @class.around

(struct_declaration
  body: (field_list) @class.inside) @class.around

(enum_declaration
  body: (enum_body) @class.inside) @class.around

(test_declaration
  (test_case
    body: (block) @test.inside)) @test.around

(parameter_list
  ((parameter) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_expression
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(field_list
  ((field_declaration
    type: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(field_initializer_list
  ((field_initializer
    value: (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(enum_member
  value: (_) @entry.inside) @entry.around

(comment) @comment.inside

(comment)+ @comment.around
