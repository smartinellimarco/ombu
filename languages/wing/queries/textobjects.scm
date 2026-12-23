(method_definition
  block: (_)? @function.inside) @function.around

(initializer
  block: (_) @function.inside) @function.around

(closure
  block: (_) @function.inside) @function.around

(class_definition
  implementation: (_) @class.inside) @class.around

(interface_definition
  implementation: (_) @class.inside) @class.around

(struct_definition
  (struct_field)+ @class.inside) @class.around

(enum_definition) @class.around

(parameter_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(argument_list
  ((_) @parameter.inside
    .
    ","? @parameter.around) @parameter.around)

(array_literal
  "["
  ((_) @entry.inside
    .
    ","? @entry.around) @entry.around)

(json_map_literal
  ((json_literal_member
    ":"
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(map_literal
  ((map_literal_member
    "=>"
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(struct_literal
  ((struct_literal_member
    ":"
    (_) @entry.inside)
    .
    ","? @entry.around) @entry.around)

(enum_definition
  ((enum_field) @entry.inside
    .
    ","? @entry.around) @entry.around)

(test_statement
  block: (_) @test.inside) @test.around

[
  (comment)
  (doc)
] @comment.inside

(comment)+ @comment.around

(doc)+ @comment.around
